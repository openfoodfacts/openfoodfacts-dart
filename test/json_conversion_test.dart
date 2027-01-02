import 'dart:convert';

import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:test/test.dart';

void main() {
  test('ProductPackaging bug - covers issues #752 and #765', () {
    const expectedProductName = 'Orange';
    final testProduct = Product()..productName = expectedProductName;
    const expectedQuantity = '75cl';
    final packing = ProductPackaging()..quantityPerUnit = expectedQuantity;
    const expectedId = '4';
    packing.shape = LocalizedTag()..id = expectedId;
    testProduct.packagings = [packing];
    final productJson = testProduct.toJson();
    final productRestored = Product.fromJson(productJson);
    expect(productRestored.productName, expectedProductName);
    final packingRestored = productRestored.packagings!.first;
    expect(packingRestored.quantityPerUnit, expectedQuantity);
    expect(packingRestored.shape!.id, expectedId);
  });

  test('ProductPackaging bug - covers Smoothie issue #6369 (part 1)', () {
    final testProduct = Product();
    testProduct.packagings = [];
    final productJson = testProduct.toJson();
    final productRestored = Product.fromJson(productJson);
    final packagings = productRestored.packagings;
    expect(packagings, isNotNull);
    expect(packagings, isEmpty);
  });

  test('ProductPackaging bug - covers Smoothie issue #6369 (part 2)', () {
    final testProduct = Product();
    testProduct.packagings = null;
    final productJson = testProduct.toJson();
    final productRestored = Product.fromJson(productJson);
    final packagings = productRestored.packagings;
    expect(packagings, isNull);
  });

  group('NutritionSet unspecified_nutrients JSON conversion', () {
    Map<String, dynamic> decodeSet(String extraJson) => jsonDecode(
      '{"per":"100g","preparation":"as_sold","source":"packaging"$extraJson}',
    ) as Map<String, dynamic>;

    test(
      'preserves empty unspecified_nutrients list across fromJson and toJson',
      () {
        final NutritionSet? nutritionSet = NutritionSet.fromJson(
          decodeSet(',"unspecified_nutrients":[]'),
        );
        expect(nutritionSet, isNotNull);
        expect(nutritionSet!.unspecifiedNutrients, isNotNull);
        expect(nutritionSet.unspecifiedNutrients, isEmpty);

        final Map<String, dynamic> json = nutritionSet.toJson();
        expect(json['unspecified_nutrients'], <String>[]);

        final NutritionSet? roundTripped = NutritionSet.fromJson(
          jsonDecode(jsonEncode(json)) as Map<String, dynamic>,
        );
        expect(roundTripped, isNotNull);
        expect(roundTripped!.unspecifiedNutrients, isNotNull);
        expect(roundTripped.unspecifiedNutrients, isEmpty);
      },
    );

    test('keeps unspecifiedNutrients null when key is missing', () {
      final NutritionSet? nutritionSet = NutritionSet.fromJson(decodeSet(''));
      expect(nutritionSet, isNotNull);
      expect(nutritionSet!.unspecifiedNutrients, isNull);
      expect(
        nutritionSet.toJson().containsKey('unspecified_nutrients'),
        isFalse,
      );
    });

    test('keeps unspecifiedNutrients null when key is explicitly null', () {
      final NutritionSet? nutritionSet = NutritionSet.fromJson(
        decodeSet(',"unspecified_nutrients":null'),
      );
      expect(nutritionSet, isNotNull);
      expect(nutritionSet!.unspecifiedNutrients, isNull);
      expect(
        nutritionSet.toJson().containsKey('unspecified_nutrients'),
        isFalse,
      );
    });

    test('preserves non-empty unspecified_nutrients list', () {
      final NutritionSet? nutritionSet = NutritionSet.fromJson(
        decodeSet(',"unspecified_nutrients":["fiber","sugars"]'),
      );
      expect(nutritionSet, isNotNull);
      expect(nutritionSet!.unspecifiedNutrients, <Nutrient>[
        Nutrient.fiber,
        Nutrient.sugars,
      ]);
      expect(nutritionSet.toJson()['unspecified_nutrients'], <String>[
        'fiber',
        'sugars',
      ]);
    });

    test(
      'keeps unspecifiedNutrients null when list contains only unknown tags',
      () {
        final NutritionSet? nutritionSet = NutritionSet.fromJson(
          decodeSet(',"unspecified_nutrients":["unknown_tag"]'),
        );
        expect(nutritionSet, isNotNull);
        expect(nutritionSet!.unspecifiedNutrients, isNull);
        expect(
          nutritionSet.toJson().containsKey('unspecified_nutrients'),
          isFalse,
        );
      },
    );

    test('preserves recognized nutrients when mixed with unknown tags', () {
      final NutritionSet? nutritionSet = NutritionSet.fromJson(
        decodeSet(',"unspecified_nutrients":["fiber","unknown_tag"]'),
      );
      expect(nutritionSet, isNotNull);
      expect(nutritionSet!.unspecifiedNutrients, <Nutrient>[Nutrient.fiber]);
      expect(nutritionSet.toJson()['unspecified_nutrients'], <String>['fiber']);
    });
  });
}
