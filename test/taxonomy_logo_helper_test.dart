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
        return http.Response(manifestJson, 200);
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
    });

    test(
      'uses GitHub Pages manifestUri and raw GitHub asset baseUri by default',
      () async {
        final MockClient client = MockClient((http.Request request) async {
          expect(
            request.url.toString(),
            'https://openfoodfacts.github.io/brand-images/index.json',
          );
          return http.Response(manifestJson, 200);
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
  });
}
