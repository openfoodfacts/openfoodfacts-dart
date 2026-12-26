import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:test/test.dart';

void main() {
  group('$SearchaliciousResult', () {
    test(
      'parses a full one-hit payload with normalized product and facets',
      () {
        final Map<String, dynamic> payload = <String, dynamic>{
          'hits': <Map<String, dynamic>>[
            <String, dynamic>{
              'code': '3017620422003',
              'product_name': 'Nutella',
              'brands': <String>['Ferrero', 'Nutella'],
              'stores': <String>['Carrefour', 'Auchan'],
              'countries': <String>['en:france', 'en:belgium'],
              'nutriscore_grade': 'e',
              'nutrition_grades': 'd',
              'selected_images': <String, dynamic>{
                'front': <String, dynamic>{
                  'display': <String, dynamic>{
                    'fr': 'https://images.openfoodfacts.org/front_fr.jpg',
                  },
                },
              },
              '_score': 12.34,
            },
          ],
          'count': 1,
          'page': 1,
          'page_size': 20,
          'page_count': 1,
          'is_count_exact': true,
          'took': 14,
          'timed_out': false,
          'warnings': <String>['sample warning'],
          'facets': <String, dynamic>{
            'brands_tags': <String, dynamic>{
              'name': 'Brands',
              'count_error_margin': 2,
              'items': <Map<String, dynamic>>[
                <String, dynamic>{
                  'key': 'ferrero',
                  'name': 'Ferrero',
                  'count': 42,
                  'selected': true,
                },
              ],
            },
          },
          'aggregations': <String, dynamic>{'ignored': true},
          'charts': <String, dynamic>{'ignored': true},
          'debug': <String, dynamic>{'ignored': true},
        };

        final SearchaliciousResult result = SearchaliciousResult.fromJson(
          payload,
        );

        expect(result.count, equals(1));
        expect(result.page, equals(1));
        expect(result.pageSize, equals(20));
        expect(result.pageCount, equals(1));
        expect(result.isCountExact, isTrue);
        expect(result.took, equals(14));
        expect(result.timedOut, isFalse);
        expect(result.warnings, equals(<String>['sample warning']));

        expect(result.hits, hasLength(1));
        final Product product = result.hits!.single;
        expect(product.barcode, equals('3017620422003'));
        expect(product.productName, equals('Nutella'));
        expect(product.brands, equals('Ferrero,Nutella'));
        expect(product.brandsTags, equals(<String>['Ferrero', 'Nutella']));
        expect(product.stores, equals('Carrefour,Auchan'));
        expect(product.storesTags, equals(<String>['Carrefour', 'Auchan']));
        expect(
          product.countriesTags,
          equals(<String>['en:france', 'en:belgium']),
        );
        expect(product.countries, isNull);
        expect(product.nutriscore, equals('e'));
        expect(product.selectedImages, isNull);

        expect(result.facets, isNotNull);
        final SearchaliciousFacet? brandsFacet = result.facets!['brands_tags'];
        expect(brandsFacet, isNotNull);
        expect(brandsFacet!.name, equals('Brands'));
        expect(brandsFacet.countErrorMargin, equals(2));
        expect(brandsFacet.items, hasLength(1));
        final SearchaliciousFacetItem item = brandsFacet.items!.single;
        expect(item.key, equals('ferrero'));
        expect(item.name, equals('Ferrero'));
        expect(item.count, equals(42));
        expect(item.selected, isTrue);
      },
    );

    test('falls back to nutrition_grades when nutriscore_grade is absent', () {
      final SearchaliciousResult result = SearchaliciousResult.fromJson(
        <String, dynamic>{
          'hits': <Map<String, dynamic>>[
            <String, dynamic>{'code': '1234567890123', 'nutrition_grades': 'c'},
          ],
        },
      );

      expect(result.hits!.single.nutriscore, equals('c'));
    });

    test('maps additives and allergens lists to tags on hits', () {
      final SearchaliciousResult result = SearchaliciousResult.fromJson(
        <String, dynamic>{
          'hits': <Map<String, dynamic>>[
            <String, dynamic>{
              'code': '3017620422003',
              'additives': <String>['en:e322', 'en:e322i'],
              'allergens': <String>['en:milk', 'en:nuts'],
            },
          ],
        },
      );

      final Product product = result.hits!.first;
      expect(product.additives, isNotNull);
      expect(product.additives!.ids, equals(<String>['en:e322', 'en:e322i']));
      expect(product.allergens, isNotNull);
      expect(product.allergens!.ids, equals(<String>['en:milk', 'en:nuts']));
    });

    test('parses an empty payload with page_count 0', () {
      final SearchaliciousResult result =
          SearchaliciousResult.fromJson(<String, dynamic>{
            'hits': <Map<String, dynamic>>[],
            'count': 0,
            'page': 1,
            'page_size': 20,
            'page_count': 0,
            'is_count_exact': true,
            'took': 3,
            'timed_out': false,
          });

      expect(result.hits, isEmpty);
      expect(result.count, equals(0));
      expect(result.pageCount, equals(0));
    });

    test('parses a minimal payload with null warnings and facets', () {
      final SearchaliciousResult result = SearchaliciousResult.fromJson(
        <String, dynamic>{},
      );

      expect(result.hits, isNull);
      expect(result.warnings, isNull);
      expect(result.facets, isNull);
    });
  });
}
