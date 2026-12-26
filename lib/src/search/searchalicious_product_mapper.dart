/// Normalizes Search-a-licious hit maps into the JSON shape expected by
/// `Product.fromJson`.
class SearchaliciousProductMapper {
  SearchaliciousProductMapper._();

  /// Returns a normalized copy of a single Search-a-licious hit map.
  static Map<String, dynamic> normalizeHit(final Map<String, dynamic> hit) {
    final Map<String, dynamic> normalized = Map<String, dynamic>.of(hit);

    final List<String>? brands = _asStringList(normalized['brands']);
    if (brands != null) {
      normalized['brands'] = brands.join(',');
      normalized['brands_tags'] ??= brands;
    }

    final List<String>? additives = _asStringList(normalized['additives']);
    if (additives != null) {
      normalized['additives_tags'] ??= additives;
    }

    final List<String>? allergens = _asStringList(normalized['allergens']);
    if (allergens != null) {
      normalized['allergens_tags'] ??= allergens;
    }

    final List<String>? stores = _asStringList(normalized['stores']);
    if (stores != null) {
      normalized['stores'] = stores.join(',');
      normalized['stores_tags'] ??= stores;
    }

    final List<String>? countries = _asStringList(normalized['countries']);
    if (countries != null) {
      normalized.remove('countries');
      normalized['countries_tags'] ??= countries;
    }

    final dynamic nutriscore =
        normalized['nutriscore_grade'] ?? normalized['nutrition_grades'];
    if (nutriscore != null) {
      normalized['nutrition_grade_fr'] ??= nutriscore;
    }

    // Search-a-licious returns a different selected_images shape than the main
    // API and adds per-hit _score metadata.
    normalized.remove('selected_images');
    normalized.remove('_score');

    return normalized;
  }

  static List<String>? _asStringList(final dynamic value) => value is List
      ? value.map((final dynamic e) => e.toString()).toList()
      : null;
}
