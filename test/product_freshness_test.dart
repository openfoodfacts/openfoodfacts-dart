import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:test/test.dart';

void main() {
  group('ProductFreshness.fromProduct', () {
    test(
      'reports isEcoscoreReady true when environmentalScoreScore is set',
      () {
        final product = Product(barcode: '3017620422003')
          ..environmentalScoreScore = 42.5;

        final freshness = ProductFreshness.fromProduct(product);

        expect(freshness.isEcoscoreReady, isTrue);
      },
    );

    test(
      'reports isEcoscoreReady true when environmentalScoreScore is zero',
      () {
        final product = Product(barcode: '3017620422003')
          ..environmentalScoreScore = 0.0;

        final freshness = ProductFreshness.fromProduct(product);

        expect(freshness.isEcoscoreReady, isTrue);
      },
    );

    test(
      'reports isEcoscoreReady false when environmentalScoreScore is null',
      () {
        final product = Product(barcode: '3017620422003');

        final freshness = ProductFreshness.fromProduct(product);

        expect(freshness.isEcoscoreReady, isFalse);
      },
    );

    test('reports isEcoscoreReady true for API 3.1+ JSON payload with environmental_score_score', () {
      final product = Product.fromJson(<String, dynamic>{
        'code': '3017620422003',
        'environmental_score_score': 75,
        'nutrition_grade_fr': 'b',
        'ingredients_tags': <String>['en:sugar'],
        'last_modified_t': 1700000000,
      });

      final freshness = ProductFreshness.fromProduct(product);

      expect(freshness.isEcoscoreReady, isTrue);
      expect(freshness.isNutriscoreReady, isTrue);
      expect(freshness.isIngredientsReady, isTrue);
      expect(freshness.lastModified, isNotNull);
    });
  });
}
