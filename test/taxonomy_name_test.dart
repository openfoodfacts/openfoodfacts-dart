import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:test/test.dart';

/// Taxonomy names of the Search-a-licious config, cf.
/// https://github.com/openfoodfacts/search-a-licious/blob/main/data/config/openfoodfacts.yml
const Map<TaxonomyName, String> _expectedOffTags = <TaxonomyName, String>{
  TaxonomyName.category: 'categories',
  TaxonomyName.label: 'labels',
  TaxonomyName.additive: 'additives',
  TaxonomyName.allergen: 'allergens',
  TaxonomyName.aminoAcid: 'amino_acids',
  TaxonomyName.country: 'countries',
  TaxonomyName.dataQuality: 'data_quality',
  TaxonomyName.foodGroup: 'food_groups',
  TaxonomyName.improvement: 'improvements',
  TaxonomyName.ingredient: 'ingredients',
  TaxonomyName.ingredientAnalysis: 'ingredients_analysis',
  TaxonomyName.ingredientProcessing: 'ingredients_processing',
  TaxonomyName.language: 'languages',
  TaxonomyName.mineral: 'minerals',
  TaxonomyName.misc: 'misc',
  TaxonomyName.novaGroup: 'nova_groups',
  TaxonomyName.nucleotide: 'nucleotides',
  TaxonomyName.nutrient: 'nutrients',
  TaxonomyName.origin: 'origins',
  TaxonomyName.otherNutritionalSubstance: 'other_nutritional_substances',
  TaxonomyName.packagingMaterial: 'packaging_materials',
  TaxonomyName.packagingRecycling: 'packaging_recycling',
  TaxonomyName.packagingShape: 'packaging_shapes',
  TaxonomyName.periodsAfterOpening: 'periods_after_opening',
  TaxonomyName.preservation: 'preservation',
  TaxonomyName.state: 'states',
  TaxonomyName.vitamin: 'vitamins',
  TaxonomyName.brand: 'brands',
};

void main() {
  group('TaxonomyName', () {
    test('offTags match the Search-a-licious taxonomy names', () {
      expect(
        _expectedOffTags.keys.toSet(),
        TaxonomyName.values.toSet(),
        reason: 'Every TaxonomyName should be checked here',
      );
      for (final TaxonomyName taxonomyName in TaxonomyName.values) {
        expect(taxonomyName.offTag, _expectedOffTags[taxonomyName]);
      }
    });

    test('fromOffTag parses the taxonomy names returned by the server', () {
      expect(TaxonomyName.fromOffTag('brands'), TaxonomyName.brand);
      expect(TaxonomyName.fromOffTag('categories'), TaxonomyName.category);
      expect(TaxonomyName.fromOffTag('brand'), isNull);
    });
  });
}
