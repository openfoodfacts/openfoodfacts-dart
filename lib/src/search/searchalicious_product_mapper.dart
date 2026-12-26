/// Internal helper that normalizes Search-a-licious hit maps into the JSON
/// shape expected by `Product.fromJson`. Not exported from the public library.
class SearchaliciousProductMapper {
  SearchaliciousProductMapper._();

  static final RegExp _langPrefix = RegExp(r'^[a-zA-Z]{2,3}:');

  static const List<String> _listToTagsKeys = <String>[
    'countries',
    'categories',
    'labels',
    'origins',
    'manufacturing_places',
    'traces',
    'states',
  ];

  /// Returns a normalized copy of a single Search-a-licious hit map.
  static Map<String, dynamic> normalizeHit(final Map<String, dynamic> hit) {
    final Map<String, dynamic> normalized = Map<String, dynamic>.of(hit);

    final List<String>? brands = _asStringList(normalized['brands']);
    if (brands != null) {
      final List<String> stripped = brands.map(_stripLangPrefix).toList();
      normalized['brands'] = stripped.join(', ');
      normalized['brands_tags'] ??= stripped
          .map((final String s) => s.toLowerCase())
          .toList();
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
      final List<String> stripped = stores.map(_stripLangPrefix).toList();
      normalized['stores'] = stripped.join(', ');
      normalized['stores_tags'] ??= stripped
          .map((final String s) => s.toLowerCase())
          .toList();
    }

    for (final String key in _listToTagsKeys) {
      final List<String>? values = _asStringList(normalized[key]);
      if (values != null) {
        normalized.remove(key);
        normalized['${key}_tags'] ??= values;
      }
    }

    final dynamic nutriscore =
        normalized['nutriscore_grade'] ?? normalized['nutrition_grades'];
    if (nutriscore != null) {
      normalized['nutrition_grade_fr'] ??= nutriscore;
    }

    // Product casts emb_codes to String, nova_groups_markers to Map,
    // packagings to List<ProductPackaging>, and selected_images to a different
    // nested map shape; Search-a-licious returns incompatible shapes (and adds
    // per-hit _score metadata).
    normalized.remove('emb_codes');
    normalized.remove('nova_groups_markers');
    normalized.remove('packagings');
    normalized.remove('selected_images');
    normalized.remove('_score');

    return normalized;
  }

  static String _stripLangPrefix(final String value) =>
      value.replaceFirst(_langPrefix, '');

  static List<String>? _asStringList(final dynamic value) =>
      value is List ? value.whereType<String>().toList() : null;
}
