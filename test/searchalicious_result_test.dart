import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:test/test.dart';

void main() {
  group('$SearchaliciousResult', () {
    test(
      'parses a real captured hit payload with normalized product and facets',
      () {
        // Trimmed capture from GET https://search.openfoodfacts.org/search?q=code:3017620422003&page_size=1&facets=brands,categories
        // (the live payload has additional fields and states; traces, origins,
        // manufacturing_places, and emb_codes are included here to exercise all
        // list-to-tags and drop rules in one test).
        final Map<String, dynamic> payload = <String, dynamic>{
          'hits': <Map<String, dynamic>>[
            <String, dynamic>{
              'code': '3017620422003',
              'product_name': 'Nutella',
              'brands': <String>['xx:ferrero', 'xx:nutella'],
              'stores': <String>[
                'Aldi',
                'Auchan',
                'Carrefour',
                'Casino',
                'Intermarché',
                'Leclerc',
                'Lidl',
                'Super U',
              ],
              'countries': <String>[
                'en:belgium',
                'en:france',
                'en:germany',
                'en:luxembourg',
              ],
              'categories': <String>[
                'en:breakfasts',
                'en:desserts',
                'en:spreads',
                'en:sweet-spreads',
                'fr:pates-a-tartiner',
                'en:chocolate-spreads',
                'en:hazelnut-spreads',
                'en:cocoa-and-hazelnuts-spreads',
                'en:confectionary-based-spreads',
              ],
              'labels': <String>['en:vegetarian', 'en:no-gluten', 'fr:triman'],
              'states': <String>[
                'en:to-be-completed',
                'en:nutrition-facts-completed',
                'en:ingredients-completed',
              ],
              'traces': <String>['en:milk', 'en:nuts'],
              'origins': <String>['en:france'],
              'manufacturing_places': <String>['en:france'],
              'emb_codes': <String>['FR 76.727.001 EC'],
              'nova_groups_markers': <Map<String, dynamic>>[
                <String, dynamic>{
                  'id': '3',
                  'marker': <Map<String, dynamic>>[
                    <String, dynamic>{'type': 'ingredients', 'id': 'en:sugar'},
                  ],
                },
              ],
              'packagings': <Map<String, dynamic>>[
                <String, dynamic>{
                  'material': 'en:plastic',
                  'number_of_units': 6,
                  'quantity_per_unit_value': 25.0,
                  'quantity_per_unit_unit': 'cl',
                  'recycling': 'en:recycle',
                  'shape': 'en:bottle',
                  'weight_measured': 10.0,
                },
                <String, dynamic>{'shape': 'en:jar'},
              ],
              'selected_images': <String, dynamic>{
                'front': <Map<String, dynamic>>[
                  <String, dynamic>{
                    'rev': 467,
                    'imgid': 123,
                    'sizes': <String, dynamic>{
                      'full': <String, dynamic>{'h': 349, 'w': 268},
                    },
                  },
                ],
              },
              'allergens': <String>['en:milk', 'en:nuts', 'en:soybeans'],
              'nutriscore_grade': 'e',
              'nutrition_grades': 'e',
              '_score': 13.684784,
            },
          ],
          'count': 1,
          'page': 1,
          'page_size': 1,
          'page_count': 1,
          'is_count_exact': true,
          'took': 14,
          'timed_out': false,
          'warnings': <String>['sample warning'],
          'facets': <String, dynamic>{
            'brands': <String, dynamic>{
              'name': 'brands',
              'count_error_margin': 2,
              'items': <Map<String, dynamic>>[
                <String, dynamic>{
                  'key': 'xx:nutella',
                  'name': 'Nutella',
                  'count': 162,
                  'selected': false,
                },
              ],
            },
            'categories': <String, dynamic>{
              'name': 'categories',
              'items': <Map<String, dynamic>>[
                <String, dynamic>{
                  'key': 'en:breakfasts',
                  'name': 'Breakfasts',
                  'count': 110,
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
        expect(result.pageSize, equals(1));
        expect(result.pageCount, equals(1));
        expect(result.isCountExact, isTrue);
        expect(result.took, equals(14));
        expect(result.timedOut, isFalse);
        expect(result.warnings, equals(<String>['sample warning']));

        expect(result.hits, hasLength(1));
        final Product product = result.hits!.single;
        expect(product.barcode, equals('3017620422003'));
        expect(product.productName, equals('Nutella'));
        expect(product.brands, equals('ferrero, nutella'));
        expect(product.brandsTags, equals(<String>['ferrero', 'nutella']));
        expect(product.stores, contains('Aldi, Auchan'));
        expect(product.storesTags, containsAll(<String>['aldi', 'auchan']));
        expect(
          product.countriesTags,
          equals(<String>[
            'en:belgium',
            'en:france',
            'en:germany',
            'en:luxembourg',
          ]),
        );
        expect(product.countries, isNull);
        expect(product.categories, isNull);
        expect(product.categoriesTags, contains('en:chocolate-spreads'));
        expect(product.labels, isNull);
        expect(product.labelsTags, contains('en:vegetarian'));
        expect(product.statesTags, contains('en:to-be-completed'));
        expect(product.traces, isNull);
        expect(product.tracesTags, equals(<String>['en:milk', 'en:nuts']));
        expect(product.origins, isNull);
        expect(product.manufacturingPlaces, isNull);
        expect(product.embCodes, isNull);
        expect(product.novaGroupsMarkers, isNull);
        expect(product.packagings, isNull);
        expect(product.nutriscore, equals('e'));
        expect(product.selectedImages, isNull);

        expect(result.facets, isNotNull);
        final SearchaliciousFacet? brandsFacet = result.facets!['brands'];
        expect(brandsFacet, isNotNull);
        expect(brandsFacet!.name, equals('brands'));
        expect(brandsFacet.countErrorMargin, equals(2));
        expect(brandsFacet.items, hasLength(1));
        final SearchaliciousFacetItem brandItem = brandsFacet.items!.single;
        expect(brandItem.key, equals('xx:nutella'));
        expect(brandItem.name, equals('Nutella'));
        expect(brandItem.count, equals(162));
        expect(brandItem.selected, isFalse);

        final SearchaliciousFacet? categoriesFacet =
            result.facets!['categories'];
        expect(categoriesFacet, isNotNull);
        expect(categoriesFacet!.items!.single.key, equals('en:breakfasts'));
        expect(categoriesFacet.items!.single.selected, isTrue);
      },
    );

    test(
      'strips language prefixes from brands and stores and lowercases tags',
      () {
        final SearchaliciousResult result = SearchaliciousResult.fromJson(
          <String, dynamic>{
            'hits': <Map<String, dynamic>>[
              <String, dynamic>{
                'code': '3017620422003',
                'brands': <String>['xx:Ferrero', 'en:Nutella'],
                'stores': <String>['fra:Carrefour', 'de:Aldi'],
              },
            ],
          },
        );

        final Product product = result.hits!.single;
        expect(product.brands, equals('Ferrero, Nutella'));
        expect(product.brandsTags, equals(<String>['ferrero', 'nutella']));
        expect(product.stores, equals('Carrefour, Aldi'));
        expect(product.storesTags, equals(<String>['carrefour', 'aldi']));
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
