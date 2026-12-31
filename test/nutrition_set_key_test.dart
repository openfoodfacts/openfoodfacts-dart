import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:test/test.dart';

void main() {
  group('$NutritionSetKey', () {
    test('fromJson returns valid key when all required fields exist', () {
      final NutritionSetKey? key = NutritionSetKey.fromJson(<String, dynamic>{
        'per': '100g',
        'preparation': 'as_sold',
        'source': 'packaging',
      });
      expect(key, isNotNull);
      expect(key!.perSize, PerSize.oneHundredGrams);
      expect(key.preparation, 'as_sold');
      expect(key.source, 'packaging');
    });

    test('fromJson returns null when json is not a map', () {
      expect(NutritionSetKey.fromJson(null), isNull);
      expect(NutritionSetKey.fromJson('invalid'), isNull);
    });

    test(
      'fromJson returns null when preparation or source is null or missing',
      () {
        expect(
          NutritionSetKey.fromJson(<String, dynamic>{
            'per': '100g',
            'source': 'packaging',
          }),
          isNull,
        );
        expect(
          NutritionSetKey.fromJson(<String, dynamic>{
            'per': '100g',
            'preparation': null,
            'source': 'packaging',
          }),
          isNull,
        );
        expect(
          NutritionSetKey.fromJson(<String, dynamic>{
            'per': '100g',
            'preparation': 'as_sold',
          }),
          isNull,
        );
        expect(
          NutritionSetKey.fromJson(<String, dynamic>{
            'per': '100g',
            'preparation': 'as_sold',
            'source': null,
          }),
          isNull,
        );
      },
    );

    test(
      'fromJson parses numeric and stringified per_quantity and last_updated_t',
      () {
        final NutritionSetKey? numericKey =
            NutritionSetKey.fromJson(<String, dynamic>{
              'per': 'serving',
              'preparation': 'as_sold',
              'source': 'packaging',
              'per_quantity': 30.5,
              'last_updated_t': 1700000000,
            });
        expect(numericKey, isNotNull);
        expect(numericKey!.perQuantity, 30.5);
        expect(numericKey.lastUpdatedT, 1700000000);

        final NutritionSetKey? stringifiedKey =
            NutritionSetKey.fromJson(<String, dynamic>{
              'per': 'serving',
              'preparation': 'as_sold',
              'source': 'packaging',
              'per_quantity': '30.5',
              'last_updated_t': '1700000000',
            });
        expect(stringifiedKey, isNotNull);
        expect(stringifiedKey!.perQuantity, 30.5);
        expect(stringifiedKey.lastUpdatedT, 1700000000);

        final NutritionSetKey? invalidNumericKey =
            NutritionSetKey.fromJson(<String, dynamic>{
              'per': 'serving',
              'preparation': 'as_sold',
              'source': 'packaging',
              'per_quantity': 'not_a_number',
              'last_updated_t': '',
            });
        expect(invalidNumericKey, isNotNull);
        expect(invalidNumericKey!.perQuantity, isNull);
        expect(invalidNumericKey.lastUpdatedT, isNull);
      },
    );
  });
}
