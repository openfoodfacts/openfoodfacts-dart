import '../model/off_tagged.dart';

/// Taxonomy Name for Elastic Search API.
///
/// The [offTag]s are the taxonomy names (mostly plural) of
/// https://github.com/openfoodfacts/search-a-licious/blob/main/data/config/openfoodfacts.yml
enum TaxonomyName implements OffTagged {
  category(offTag: 'categories'),
  label(offTag: 'labels'),
  additive(offTag: 'additives'),
  allergen(offTag: 'allergens'),
  aminoAcid(offTag: 'amino_acids'),
  country(offTag: 'countries'),
  dataQuality(offTag: 'data_quality'),
  foodGroup(offTag: 'food_groups'),
  improvement(offTag: 'improvements'),
  ingredient(offTag: 'ingredients'),
  ingredientAnalysis(offTag: 'ingredients_analysis'),
  ingredientProcessing(offTag: 'ingredients_processing'),
  language(offTag: 'languages'),
  mineral(offTag: 'minerals'),
  misc(offTag: 'misc'),
  novaGroup(offTag: 'nova_groups'),
  nucleotide(offTag: 'nucleotides'),
  nutrient(offTag: 'nutrients'),
  origin(offTag: 'origins'),
  otherNutritionalSubstance(offTag: 'other_nutritional_substances'),
  packagingMaterial(offTag: 'packaging_materials'),
  packagingRecycling(offTag: 'packaging_recycling'),
  packagingShape(offTag: 'packaging_shapes'),
  periodsAfterOpening(offTag: 'periods_after_opening'),
  preservation(offTag: 'preservation'),
  state(offTag: 'states'),
  vitamin(offTag: 'vitamins'),
  brand(offTag: 'brands');

  const TaxonomyName({required this.offTag});

  @override
  final String offTag;

  /// Returns the [TaxonomyName] that matches the [offTag].
  static TaxonomyName? fromOffTag(String? offTag) =>
      OffTagged.fromOffTag(offTag, TaxonomyName.values) as TaxonomyName?;
}
