import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:test/test.dart';

void main() {
  group('TaxonomyLogoHelper.normalizeTag', () {
    test('normalizes language prefixes, casing, accents, and symbols', () {
      expect(TaxonomyLogoHelper.normalizeTag('xx:nutella'), 'nutella');
      expect(TaxonomyLogoHelper.normalizeTag('Nutella'), 'nutella');
      expect(TaxonomyLogoHelper.normalizeTag('en:carrefour'), 'carrefour');
      expect(TaxonomyLogoHelper.normalizeTag('Carrefour'), 'carrefour');
      expect(TaxonomyLogoHelper.normalizeTag("L'Oréal"), 'loreal');
      expect(TaxonomyLogoHelper.normalizeTag("L'Ore\u0301al"), 'loreal');
      expect(
        TaxonomyLogoHelper.normalizeTag('Vičiūnai-Konzern'),
        'viciunai-konzern',
      );
      expect(
        TaxonomyLogoHelper.normalizeTag('Vic\u030ciu\u0304nai-Konzern'),
        'viciunai-konzern',
      );
      expect(TaxonomyLogoHelper.normalizeTag('Sujātā'), 'sujata');
      expect(TaxonomyLogoHelper.normalizeTag('Suja\u0304ta\u0304'), 'sujata');
      expect(TaxonomyLogoHelper.normalizeTag('Ｎｕｔｅｌｌａ'), 'nutella');
      expect(TaxonomyLogoHelper.normalizeTag('ﬁancée'), 'fiancee');
      expect(TaxonomyLogoHelper.normalizeTag('oﬃce'), 'office');
      expect(TaxonomyLogoHelper.normalizeTag('Brand ①'), 'brand-1');
      expect(TaxonomyLogoHelper.normalizeTag('BRAND ①'), 'brand-1');
      expect(TaxonomyLogoHelper.normalizeTag('Brand ⓐ'), 'brand-a');
      expect(TaxonomyLogoHelper.normalizeTag('Brand 𝔞'), 'brand-a');
      expect(TaxonomyLogoHelper.normalizeTag('Brand ⑴'), 'brand-1');
      expect(TaxonomyLogoHelper.normalizeTag('Ångström'), 'angstrom');
      expect(TaxonomyLogoHelper.normalizeTag('Louis Ⅳ'), 'louis-iv');
      expect(TaxonomyLogoHelper.normalizeTag('test ¼'), 'test-14');
      expect(TaxonomyLogoHelper.normalizeTag('&pizza'), 'pizza');
      expect(TaxonomyLogoHelper.normalizeTag('7-Up'), '7-up');
      expect(TaxonomyLogoHelper.normalizeTag('  fr:   '), '');
      expect(TaxonomyLogoHelper.normalizeTag(''), '');
    });
  });

  group('TaxonomyLogoHelper resolution & caching', () {
    final String manifestJson = jsonEncode(<String, dynamic>{
      'version': 1,
      'brands': <String, String>{
        'nutella': 'xx/brands/Nutella.svg',
        '7-up': 'xx/brands/7-Up-2.svg',
        'and-pizza': 'xx/brands/&pizza.svg',
        '3m-company': 'xx/brands/3M Company.svg',
        'cest-qui-le-patron': "xx/brands/C'est-qui-le-Patron-?!.png",
        'viciunai-konzern': 'xx/brands/Viciunai-Konzern.svg',
        'sujata': 'xx/brands/Sujata.png',
        'loreal': 'xx/brands/Loreal.svg',
        'brand-1': 'xx/brands/Brand ①.svg',
        '1664': 'xx/brands/1664.jpg',
      },
      'stores': <String, String>{
        'carrefour': 'xx/stores/Carrefour.svg',
        '10-11': 'xx/stores/10-11.png',
      },
      'raster': <String, dynamic>{
        'brands': <String, String>{'nutella': 'xx/brands/nutella.png'},
        'stores': <String, String>{'carrefour': 'xx/stores/carrefour.png'},
      },
    });

    test('resolves brands and stores and caches manifest HTTP call', () async {
      int fetchCount = 0;
      final MockClient client = MockClient((http.Request request) async {
        fetchCount++;
        expect(
          request.url.toString(),
          'https://cdn.example.org/brand-images/index.json',
        );
        return http.Response.bytes(utf8.encode(manifestJson), 200);
      });

      final TaxonomyLogoHelper helper = TaxonomyLogoHelper(
        baseUri: Uri.parse('https://cdn.example.org/brand-images'),
        httpClient: client,
      );

      final Uri? nutellaSvg = await helper.getLogoUri(
        LogoCategory.brands,
        'xx:Nutella',
      );
      expect(
        nutellaSvg.toString(),
        'https://cdn.example.org/brand-images/xx/brands/Nutella.svg',
      );

      final Uri? carrefourPng = await helper.getLogoUri(
        LogoCategory.stores,
        'en:Carrefour',
        preference: LogoFormatPreference.preferPng,
      );
      expect(
        carrefourPng.toString(),
        'https://cdn.example.org/brand-images/xx/stores/carrefour.png',
      );

      final Uri? store1011 = await helper.getLogoUri(
        LogoCategory.stores,
        '10-11',
      );
      expect(
        store1011.toString(),
        'https://cdn.example.org/brand-images/xx/stores/10-11.png',
      );

      final Uri? missing = await helper.getLogoUri(
        LogoCategory.brands,
        'unknown-brand-xyz',
      );
      expect(missing, isNull);
      expect(fetchCount, 1);

      await helper.getLogoUri(LogoCategory.brands, '1664', forceRefresh: true);
      expect(fetchCount, 2);
    });

    test('resolves special characters cleanly and handles facades', () {
      final TaxonomyLogoManifest manifest = TaxonomyLogoManifest.fromJson(
        jsonDecode(manifestJson) as Map<String, dynamic>,
      );
      final TaxonomyLogoHelper shared = TaxonomyLogoHelper.fromManifest(
        manifest,
      );
      final BrandImageHelper brands = BrandImageHelper(helper: shared);
      final StoreImageHelper stores = StoreImageHelper(helper: shared);

      expect(
        brands.resolveBrandLogoUriSync('and-pizza').toString(),
        'https://raw.githubusercontent.com/openfoodfacts/brand-images/main/xx/brands/&pizza.svg',
      );
      expect(
        brands.resolveBrandLogoUriSync('3M Company').toString(),
        'https://raw.githubusercontent.com/openfoodfacts/brand-images/main/xx/brands/3M%20Company.svg',
      );
      expect(
        brands.resolveBrandLogoUriSync('cest-qui-le-patron').toString(),
        "https://raw.githubusercontent.com/openfoodfacts/brand-images/main/xx/brands/C'est-qui-le-Patron-%3F!.png",
      );
      expect(
        stores.resolveStoreLogoUriSync('Carrefour').toString(),
        'https://raw.githubusercontent.com/openfoodfacts/brand-images/main/xx/stores/Carrefour.svg',
      );
      expect(
        brands.resolveBrandLogoUriSync('Vičiūnai-Konzern').toString(),
        'https://raw.githubusercontent.com/openfoodfacts/brand-images/main/xx/brands/Viciunai-Konzern.svg',
      );
      expect(
        brands
            .resolveBrandLogoUriSync('Vic\u030ciu\u0304nai-Konzern')
            .toString(),
        'https://raw.githubusercontent.com/openfoodfacts/brand-images/main/xx/brands/Viciunai-Konzern.svg',
      );
      expect(
        brands.resolveBrandLogoUriSync('Sujātā').toString(),
        'https://raw.githubusercontent.com/openfoodfacts/brand-images/main/xx/brands/Sujata.png',
      );
      expect(
        brands.resolveBrandLogoUriSync('Suja\u0304ta\u0304').toString(),
        'https://raw.githubusercontent.com/openfoodfacts/brand-images/main/xx/brands/Sujata.png',
      );
      expect(
        brands.resolveBrandLogoUriSync("L'Ore\u0301al").toString(),
        'https://raw.githubusercontent.com/openfoodfacts/brand-images/main/xx/brands/Loreal.svg',
      );
      expect(
        brands.resolveBrandLogoUriSync('Brand ①').toString(),
        'https://raw.githubusercontent.com/openfoodfacts/brand-images/main/xx/brands/Brand%20%E2%91%A0.svg',
      );
    });

    test(
      'uses GitHub Pages manifestUri and raw GitHub asset baseUri by default',
      () async {
        final MockClient client = MockClient((http.Request request) async {
          expect(
            request.url.toString(),
            'https://openfoodfacts.github.io/brand-images/index.json',
          );
          return http.Response.bytes(utf8.encode(manifestJson), 200);
        });

        final TaxonomyLogoHelper helper = TaxonomyLogoHelper(
          httpClient: client,
        );
        final Uri? uri = await helper.getLogoUri(
          LogoCategory.brands,
          'xx:nutella',
        );
        expect(
          uri.toString(),
          'https://raw.githubusercontent.com/openfoodfacts/brand-images/main/xx/brands/Nutella.svg',
        );
      },
    );

    test('throws ClientException on non-200 manifest fetch', () async {
      final MockClient failingClient = MockClient(
        (_) async => http.Response('Not Found', 404),
      );
      final TaxonomyLogoHelper helper = TaxonomyLogoHelper(
        httpClient: failingClient,
      );

      await expectLater(
        helper.loadManifest(),
        throwsA(isA<http.ClientException>()),
      );
      expect(helper.hasCachedManifest, isFalse);
    });

    test('accepts empty category objects and preserves cache on invalid category-map types', () async {
      int call = 0;
      final MockClient client = MockClient((_) async {
        call++;
        if (call == 1) {
          return http.Response.bytes(utf8.encode(manifestJson), 200);
        }
        if (call == 2) {
          return http.Response('{"brands":[],"stores":[]}', 200);
        }
        return http.Response('{"version":1,"brands":{},"stores":{}}', 200);
      });

      final TaxonomyLogoHelper helper = TaxonomyLogoHelper(
        baseUri: Uri.parse('https://cdn.example.org/brand-images'),
        httpClient: client,
      );

      await helper.loadManifest();
      expect(
        helper.resolveLogoUriSync(LogoCategory.brands, 'Brand ①').toString(),
        'https://cdn.example.org/brand-images/xx/brands/Brand%20%E2%91%A0.svg',
      );
      expect(
        helper.resolveLogoUriSync(LogoCategory.brands, 'nutella').toString(),
        'https://cdn.example.org/brand-images/xx/brands/Nutella.svg',
      );

      // Invalid category-map types must reject without wiping the cached manifest.
      await expectLater(
        helper.loadManifest(forceRefresh: true),
        throwsA(isA<FormatException>()),
      );
      expect(
        helper.resolveLogoUriSync(LogoCategory.brands, 'nutella').toString(),
        'https://cdn.example.org/brand-images/xx/brands/Nutella.svg',
      );

      // Valid empty objects are still accepted.
      final TaxonomyLogoManifest emptyManifest = await helper.loadManifest(
        forceRefresh: true,
      );
      expect(emptyManifest.brands, isEmpty);
      expect(emptyManifest.stores, isEmpty);
      expect(helper.resolveLogoUriSync(LogoCategory.brands, 'nutella'), isNull);

      expect(
        () => TaxonomyLogoManifest.fromJson(<String, dynamic>{
          'raster': <String>[],
        }),
        throwsA(isA<FormatException>()),
      );
    });

    test(
      'ignores stale manifest responses when a newer load has started',
      () async {
        final Completer<http.Response> staleCompleter =
            Completer<http.Response>();
        final Completer<http.Response> freshCompleter =
            Completer<http.Response>();
        int requestCount = 0;

        final MockClient client = MockClient((_) {
          requestCount++;
          return requestCount == 1
              ? staleCompleter.future
              : freshCompleter.future;
        });

        final TaxonomyLogoHelper helper = TaxonomyLogoHelper(
          baseUri: Uri.parse('https://cdn.example.org/brand-images'),
          httpClient: client,
        );

        final Future<TaxonomyLogoManifest> olderLoad = helper.loadManifest();
        final Future<TaxonomyLogoManifest> newerLoad = helper.loadManifest(
          forceRefresh: true,
        );

        freshCompleter.complete(
          http.Response(
            jsonEncode(<String, dynamic>{
              'version': 2,
              'brands': <String, String>{'nutella': 'xx/brands/new.svg'},
            }),
            200,
          ),
        );
        final TaxonomyLogoManifest newerManifest = await newerLoad;
        expect(newerManifest.version, 2);
        expect(
          helper.resolveLogoUriSync(LogoCategory.brands, 'nutella').toString(),
          'https://cdn.example.org/brand-images/xx/brands/new.svg',
        );

        staleCompleter.complete(
          http.Response(
            jsonEncode(<String, dynamic>{
              'version': 1,
              'brands': <String, String>{'nutella': 'xx/brands/stale.svg'},
            }),
            200,
          ),
        );
        final TaxonomyLogoManifest olderManifest = await olderLoad;
        expect(olderManifest.version, 1);
        expect(
          helper.resolveLogoUriSync(LogoCategory.brands, 'nutella').toString(),
          'https://cdn.example.org/brand-images/xx/brands/new.svg',
        );
      },
    );

    test('keeps cache empty if newest overlapping load fails before older completes', () async {
      final Completer<http.Response> olderCompleter =
          Completer<http.Response>();
      final Completer<http.Response> newerCompleter =
          Completer<http.Response>();
      int requestCount = 0;

      final MockClient client = MockClient((_) {
        requestCount++;
        return requestCount == 1
            ? olderCompleter.future
            : newerCompleter.future;
      });

      final TaxonomyLogoHelper helper = TaxonomyLogoHelper(httpClient: client);

      final Future<TaxonomyLogoManifest> olderLoad = helper.loadManifest();
      final Future<TaxonomyLogoManifest> newerLoad = helper.loadManifest(
        forceRefresh: true,
      );

      newerCompleter.complete(http.Response('Server Error', 500));
      await expectLater(newerLoad, throwsA(isA<http.ClientException>()));

      olderCompleter.complete(
        http.Response.bytes(utf8.encode(manifestJson), 200),
      );
      final TaxonomyLogoManifest olderManifest = await olderLoad;
      expect(olderManifest.brands['nutella'], 'xx/brands/Nutella.svg');
      expect(helper.hasCachedManifest, isFalse);
    });

    test('resolves parallel async lookup even when a newer load prevents caching it', () async {
      final Completer<http.Response> firstCompleter =
          Completer<http.Response>();
      final Completer<http.Response> secondCompleter =
          Completer<http.Response>();
      int requestCount = 0;

      final MockClient client = MockClient((_) {
        requestCount++;
        return requestCount == 1
            ? firstCompleter.future
            : secondCompleter.future;
      });

      final TaxonomyLogoHelper helper = TaxonomyLogoHelper(
        baseUri: Uri.parse('https://cdn.example.org/brand-images'),
        httpClient: client,
      );

      final Future<Uri?> firstLookup = helper.getLogoUri(
        LogoCategory.brands,
        'nutella',
      );
      final Future<Uri?> secondLookup = helper.getLogoUri(
        LogoCategory.stores,
        'carrefour',
        forceRefresh: true,
      );

      // First request finishes before second while cache write is gated by generation.
      firstCompleter.complete(
        http.Response(
          jsonEncode(<String, dynamic>{
            'version': 1,
            'brands': <String, String>{'nutella': 'xx/brands/first.svg'},
          }),
          200,
        ),
      );
      expect(
        (await firstLookup).toString(),
        'https://cdn.example.org/brand-images/xx/brands/first.svg',
      );
      expect(helper.hasCachedManifest, isFalse);

      secondCompleter.complete(
        http.Response(
          jsonEncode(<String, dynamic>{
            'version': 2,
            'stores': <String, String>{'carrefour': 'xx/stores/second.svg'},
          }),
          200,
        ),
      );
      expect(
        (await secondLookup).toString(),
        'https://cdn.example.org/brand-images/xx/stores/second.svg',
      );
      expect(helper.hasCachedManifest, isTrue);
    });

    test('rejects manifest paths that attempt directory traversal', () {
      final TaxonomyLogoHelper helper = TaxonomyLogoHelper.fromManifest(
        TaxonomyLogoManifest(
          version: 1,
          brands: <String, String>{
            'traversal-primary': '../secret/logo.png',
            'nested-traversal': 'xx/../../secret/logo.png',
            'dot-segment': './xx/brands/logo.png',
            'backslash': r'..\secret\logo.png',
            'svg-with-traversal-raster': 'xx/brands/logo.svg',
          },
          brandsRaster: <String, String>{
            'svg-with-traversal-raster': '../secret/raster.png',
          },
        ),
        baseUri: Uri.parse('https://cdn.example.org/brand-images'),
      );

      expect(
        helper.resolveLogoUriSync(LogoCategory.brands, 'traversal-primary'),
        isNull,
      );
      expect(
        helper.resolveLogoUriSync(LogoCategory.brands, 'nested-traversal'),
        isNull,
      );
      expect(
        helper.resolveLogoUriSync(LogoCategory.brands, 'dot-segment'),
        isNull,
      );
      expect(
        helper.resolveLogoUriSync(LogoCategory.brands, 'backslash'),
        isNull,
      );
      expect(
        helper.resolveLogoUriSync(
          LogoCategory.brands,
          'svg-with-traversal-raster',
          preference: LogoFormatPreference.preferPng,
        ),
        isNull,
      );
    });

    test(
      'shares in-flight manifest load between concurrent cold lookups',
      () async {
        final Completer<http.Response> completer = Completer<http.Response>();
        int requestCount = 0;

        final MockClient client = MockClient((_) {
          requestCount++;
          return completer.future;
        });

        final TaxonomyLogoHelper helper = TaxonomyLogoHelper(
          baseUri: Uri.parse('https://cdn.example.org/brand-images'),
          httpClient: client,
        );

        final Future<Uri?> firstLookup = helper.getLogoUri(
          LogoCategory.brands,
          'nutella',
        );
        final Future<Uri?> secondLookup = helper.getLogoUri(
          LogoCategory.stores,
          'carrefour',
        );

        await Future<void>.delayed(Duration.zero);
        expect(requestCount, 1);

        completer.complete(
          http.Response(
            jsonEncode(<String, dynamic>{
              'version': 1,
              'brands': <String, String>{'nutella': 'xx/brands/nutella.svg'},
              'stores': <String, String>{
                'carrefour': 'xx/stores/carrefour.svg',
              },
            }),
            200,
          ),
        );

        expect(
          (await firstLookup).toString(),
          'https://cdn.example.org/brand-images/xx/brands/nutella.svg',
        );
        expect(
          (await secondLookup).toString(),
          'https://cdn.example.org/brand-images/xx/stores/carrefour.svg',
        );
        expect(requestCount, 1);
      },
    );
  });
}
