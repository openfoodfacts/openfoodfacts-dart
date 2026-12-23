import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:test/test.dart';

void main() {
  group('ProductFreshness.fromProduct', () {
    test('reads environmentalScoreScore for isEcoscoreReady', () {
      final Product productWithEnvScore = Product(
        barcode: '1234567890123',
        nutriscore: 'b',
        ingredientsTags: <String>['en:water'],
      )..environmentalScoreScore = 75;
      final ProductFreshness freshnessReady = ProductFreshness.fromProduct(
        productWithEnvScore,
      );
      expect(freshnessReady.isEcoscoreReady, isTrue);
      expect(freshnessReady.isNutriscoreReady, isTrue);
      expect(freshnessReady.isIngredientsReady, isTrue);

      final Product productWithoutEnvScore = Product(barcode: '1234567890123')
        // ignore: deprecated_member_use_from_same_package
        ..ecoscoreScoreV3 = 75;
      final ProductFreshness freshnessNotReady = ProductFreshness.fromProduct(
        productWithoutEnvScore,
      );
      expect(freshnessNotReady.isEcoscoreReady, isFalse);
      expect(freshnessNotReady.isNutriscoreReady, isFalse);
      expect(freshnessNotReady.isIngredientsReady, isFalse);
    });
  });
}
