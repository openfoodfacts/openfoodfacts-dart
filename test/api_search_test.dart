@Tags(['live', 'search'])
library;

import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:test/test.dart';

import 'test_constants.dart';

/// Tests around the Elastic Search API.
void main() {
  OpenFoodAPIConfiguration.userAgent = TestConstants.TEST_USER_AGENT;
  const uriHelper = uriHelperFoodProd;

  group('$OpenFoodSearchAPIClient autocomplete', () {
    const int maxSize = 5;
    const OpenFoodFactsLanguage language = OpenFoodFactsLanguage.FRENCH;

    void basicTest(AutocompleteSearchResult result) {
      expect(result.took, greaterThanOrEqualTo(0));
      expect(result.timedOut, false);
      expect(result.options, isNotNull);
      expect(result.options!.length, lessThanOrEqualTo(maxSize));
    }

    Future<AutocompleteSearchResult?> autocomplete({
      required String query,
      required List<TaxonomyName> taxonomyNames,
      required OpenFoodFactsLanguage language,
      Fuzziness fuzziness = Fuzziness.none,
    }) async {
      try {
        final AutocompleteSearchResult result =
            await OpenFoodSearchAPIClient.autocomplete(
              query: query,
              taxonomyNames: taxonomyNames,
              language: language,
              size: maxSize,
              fuzziness: fuzziness,
              uriHelper: uriHelper,
            );
        basicTest(result);
        return result;
      } on HttpStatusException catch (e) {
        if (e.statusCode >= 500) {
          markTestSkipped(
            'Server (${uriHelper.domain}) returned HTTP ${e.statusCode}; '
            'integration assertions were not completed.',
          );
          return null;
        }
        rethrow;
      }
    }

    test('category with existing matches', () async {
      const TaxonomyName taxonomyName = TaxonomyName.category;
      final AutocompleteSearchResult? result = await autocomplete(
        query: 'pizza',
        taxonomyNames: <TaxonomyName>[taxonomyName],
        language: language,
      );
      if (result == null) {
        return;
      }
      expect(result.options, hasLength(maxSize));
      for (final AutocompleteSingleResult item in result.options!) {
        expect(item.id, contains(':'));
        expect(item.taxonomyName, taxonomyName);
      }
    });

    test('category with non existing matches', () async {
      const TaxonomyName taxonomyName = TaxonomyName.category;
      final AutocompleteSearchResult? result = await autocomplete(
        query: 'pifsehjfsjkvnskjvbehjszza',
        taxonomyNames: <TaxonomyName>[taxonomyName],
        language: language,
      );
      if (result == null) {
        return;
      }
      expect(result.options, isEmpty);
    });

    test('all fuzziness levels', () async {
      const TaxonomyName taxonomyName = TaxonomyName.country;
      const String expectedValue = 'France';
      const Map<String, Fuzziness> inputs = <String, Fuzziness>{
        expectedValue: Fuzziness.none,
        'Franse': Fuzziness.one,
        'Frense': Fuzziness.two,
      };
      for (final String inputValue in inputs.keys) {
        final AutocompleteSearchResult? result = await autocomplete(
          // possibly with a typo
          query: inputValue,
          taxonomyNames: <TaxonomyName>[taxonomyName],
          language: language,
          // supposed to fix the typo (if relevant)
          fuzziness: inputs[inputValue]!,
        );
        if (result == null) {
          return;
        }
        expect(result.options, isNotEmpty);
        bool found = false;
        for (final AutocompleteSingleResult item in result.options!) {
          expect(item.id, contains(':'));
          expect(item.taxonomyName, taxonomyName);
          if (item.text == expectedValue) {
            found = true;
          }
        }
        expect(found, isTrue);
      }
    });

    bool serverDown = false;

    Future<void> simpleTest(
      TaxonomyName taxonomyName,
      String query,
      String expectedValue, {
      OpenFoodFactsLanguage language = OpenFoodFactsLanguage.FRENCH,
    }) async {
      if (serverDown) {
        markTestSkipped('server returned 5xx earlier');
        return;
      }
      final AutocompleteSearchResult? result = await autocomplete(
        query: query,
        taxonomyNames: <TaxonomyName>[taxonomyName],
        language: language,
        fuzziness: Fuzziness.none,
      );
      if (result == null) {
        serverDown = true;
        return;
      }
      expect(result.options, isNotEmpty);
      bool found = false;
      for (final AutocompleteSingleResult item in result.options!) {
        expect(item.id, contains(':'));
        expect(item.taxonomyName, taxonomyName);
        if (item.text == expectedValue) {
          found = true;
        }
      }
      expect(found, isTrue);
    }

    test('all taxonomy names', () async {
      await simpleTest(TaxonomyName.category, 'sky', 'Skyr nature');
      await simpleTest(TaxonomyName.label, 'fsc', 'FSC Mix');
      await simpleTest(TaxonomyName.additive, 'E100', 'E1001');
      await simpleTest(TaxonomyName.allergen, 'mouta', 'moutarde');
      await simpleTest(TaxonomyName.aminoAcid, 'L-argin', 'L-arginine');
      await simpleTest(TaxonomyName.country, 'fra', 'France');
      await simpleTest(
        TaxonomyName.dataQuality,
        'Valeur nutritionnelle',
        'Valeur nutritionnelle supérieure à 3800 - Energie',
      );
      await simpleTest(
        TaxonomyName.foodGroup,
        'fromage per',
        'Fromage persillé',
      );
      await simpleTest(
        TaxonomyName.improvement,
        'Nutrition - Hau',
        'Nutrition - Haut taux de sel pour la catégorie',
      );
      await simpleTest(TaxonomyName.ingredient, 'fromage bla', 'Fromage blanc');
      await simpleTest(TaxonomyName.ingredientAnalysis, 'végé', 'Végétarien');
      await simpleTest(TaxonomyName.ingredientProcessing, 'enri', 'enrichi');
      await simpleTest(TaxonomyName.language, 'fran', 'français');
      await simpleTest(TaxonomyName.mineral, 'zi', 'Zinc');
      await simpleTest(TaxonomyName.misc, 'nutriscore', 'NutriScore - Calculé');
      await simpleTest(
        TaxonomyName.novaGroup,
        'aliments',
        'Aliments transformés',
      );
      await simpleTest(
        TaxonomyName.nucleotide,
        'adénosine mon',
        'Adénosine monophosphate',
      );
      await simpleTest(TaxonomyName.nutrient, 'prot', 'Protéine');
      await simpleTest(TaxonomyName.origin, 'prove', 'Provence');
      await simpleTest(
        TaxonomyName.otherNutritionalSubstance,
        'chol',
        'Choline',
      );
      await simpleTest(TaxonomyName.packagingMaterial, 'verr', 'Verre');
      await simpleTest(
        TaxonomyName.packagingRecycling,
        'compost',
        'Compostable',
      );
      await simpleTest(TaxonomyName.packagingShape, 'boute', 'Bouteille');
      await simpleTest(TaxonomyName.periodsAfterOpening, '21', '21 mois');
      await simpleTest(TaxonomyName.preservation, 'cons', 'Conserve');
      await simpleTest(TaxonomyName.state, 'emball', 'Emballage complété');
      await simpleTest(TaxonomyName.vitamin, 'b', 'b12');
      await simpleTest(
        TaxonomyName.brand,
        'carref',
        'Carrefour',
        language: OpenFoodFactsLanguage.ENGLISH,
      );
    }, timeout: Timeout(Duration(seconds: 90)));

    test('language', () async {
      // same query, different language: different suggestions
      await simpleTest(TaxonomyName.ingredientProcessing, 'enri', 'enrichi');
      await simpleTest(
        TaxonomyName.ingredientProcessing,
        'enri',
        'Enriched',
        language: OpenFoodFactsLanguage.ENGLISH,
      );
    });
  });
}
