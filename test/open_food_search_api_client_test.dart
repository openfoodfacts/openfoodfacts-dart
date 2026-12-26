import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:test/test.dart';

import 'test_constants.dart';

void main() {
  OpenFoodAPIConfiguration.userAgent = TestConstants.TEST_USER_AGENT;

  group('$OpenFoodSearchAPIClient search', () {
    test('builds expected host, path, and query parameters', () async {
      late Uri capturedUri;
      final MockClient mockClient = MockClient((
        final http.Request request,
      ) async {
        capturedUri = request.url;
        return http.Response.bytes(
          utf8.encode(
            jsonEncode(<String, dynamic>{
              'hits': <Map<String, dynamic>>[
                <String, dynamic>{
                  'code': '3017620422003',
                  'product_name': 'Nutella',
                  'brands': <String>['xx:Ferrero'],
                },
              ],
              'count': 1,
              'page': 2,
              'page_size': 15,
              'page_count': 1,
              'is_count_exact': true,
              'took': 5,
              'timed_out': false,
            }),
          ),
          200,
          headers: <String, String>{'content-type': 'application/json'},
        );
      });

      final SearchaliciousResult result = await http.runWithClient(
        () => OpenFoodSearchAPIClient.search(
          query: 'nutella',
          languages: <OpenFoodFactsLanguage>[
            OpenFoodFactsLanguage.FRENCH,
            OpenFoodFactsLanguage.ENGLISH,
          ],
          page: 2,
          pageSize: 15,
          fields: <ProductField>[ProductField.BARCODE, ProductField.NAME],
          sortBy: 'popularity_key',
          facets: <String>['brands', 'categories'],
          boostPhrase: true,
          indexId: 'off',
          countriesTags: <String>['en:france'],
        ),
        () => mockClient,
      );

      expect(capturedUri.host, equals('search.openfoodfacts.org'));
      expect(capturedUri.path, equals('/search'));
      expect(capturedUri.queryParameters.containsKey('app_name'), isFalse);
      expect(
        capturedUri.queryParameters['q'],
        equals('nutella countries:"en:france"'),
      );
      expect(capturedUri.queryParameters['langs'], equals('fr,en'));
      expect(capturedUri.queryParameters['page'], equals('2'));
      expect(capturedUri.queryParameters['page_size'], equals('15'));
      expect(
        capturedUri.queryParameters['fields'],
        equals('code,product_name'),
      );
      expect(capturedUri.queryParameters['sort_by'], equals('popularity_key'));
      expect(
        capturedUri.queryParameters['facets'],
        equals('brands,categories'),
      );
      expect(capturedUri.queryParameters['boost_phrase'], equals('true'));
      expect(capturedUri.queryParameters['index_id'], equals('off'));
      expect(result.hits, hasLength(1));
      expect(result.hits!.single.barcode, equals('3017620422003'));
    });

    test('ORs multiple countries in the Lucene query', () async {
      late Uri capturedUri;
      final MockClient mockClient = MockClient((
        final http.Request request,
      ) async {
        capturedUri = request.url;
        return http.Response.bytes(
          utf8.encode(jsonEncode(<String, dynamic>{'hits': <dynamic>[]})),
          200,
        );
      });

      await http.runWithClient(
        () => OpenFoodSearchAPIClient.search(
          query: 'nutella',
          countriesTags: <String>['en:france', 'en:belgium'],
        ),
        () => mockClient,
      );

      expect(
        capturedUri.queryParameters['q'],
        equals('nutella (countries:"en:france" OR countries:"en:belgium")'),
      );
    });

    test('ignores blank country tags', () async {
      late Uri capturedUri;
      final MockClient mockClient = MockClient((
        final http.Request request,
      ) async {
        capturedUri = request.url;
        return http.Response.bytes(
          utf8.encode(jsonEncode(<String, dynamic>{'hits': <dynamic>[]})),
          200,
        );
      });

      await http.runWithClient(
        () => OpenFoodSearchAPIClient.search(
          query: 'nutella',
          countriesTags: <String>['   ', ''],
        ),
        () => mockClient,
      );

      expect(capturedUri.queryParameters['q'], equals('nutella'));
    });

    test('throws when query is blank and sortBy is null', () {
      expect(
        () => OpenFoodSearchAPIClient.search(query: '   '),
        throwsA(isA<Exception>()),
      );
      expect(() => OpenFoodSearchAPIClient.search(), throwsA(isA<Exception>()));
      expect(
        () => OpenFoodSearchAPIClient.search(countriesTags: <String>['   ']),
        throwsA(isA<Exception>()),
      );
    });

    test('allows blank query when sortBy is provided', () async {
      late Uri capturedUri;
      final MockClient mockClient = MockClient((
        final http.Request request,
      ) async {
        capturedUri = request.url;
        return http.Response.bytes(
          utf8.encode(jsonEncode(<String, dynamic>{'hits': <dynamic>[]})),
          200,
        );
      });

      await http.runWithClient(
        () => OpenFoodSearchAPIClient.search(
          query: ' ',
          sortBy: 'popularity_key',
        ),
        () => mockClient,
      );

      expect(capturedUri.queryParameters.containsKey('q'), isFalse);
      expect(capturedUri.queryParameters['sort_by'], equals('popularity_key'));
    });

    test('throws HttpStatusException on 422 response', () async {
      final MockClient mockClient = MockClient(
        (final http.Request request) async =>
            http.Response('{"detail":"Invalid index_id"}', 422),
      );

      await expectLater(
        () => http.runWithClient(
          () =>
              OpenFoodSearchAPIClient.search(query: 'nutella', indexId: 'obf'),
          () => mockClient,
        ),
        throwsA(
          isA<HttpStatusException>().having(
            (final HttpStatusException e) => e.statusCode,
            'statusCode',
            422,
          ),
        ),
      );
    });
  });
}
