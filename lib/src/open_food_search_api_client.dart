import 'dart:convert';

import 'package:http/http.dart';

import 'model/user.dart';
import 'utils/http_helper.dart';
import 'utils/http_status_exception.dart';
import 'utils/language_helper.dart';
import 'utils/open_food_api_configuration.dart';
import 'search/autocomplete_search_result.dart';
import 'search/fuzziness.dart';
import 'search/searchalicious_result.dart';
import 'search/taxonomy_name.dart';
import 'utils/product_fields.dart';
import 'utils/uri_helper.dart';

/// Client calls of the Open Food Facts search API (autocomplete and
/// Search-a-licious).
class OpenFoodSearchAPIClient {
  OpenFoodSearchAPIClient._();

  /// Subdomain of the search API.
  static const String _subdomain = 'search';

  /// Host of the search API.
  static String _getHost(UriProductHelper uriHelper) =>
      uriHelper.getHost(_subdomain);

  /// Returns a list of suggestions.
  ///
  /// /!\ For brands, language must be English.
  static Future<AutocompleteSearchResult> autocomplete({
    required String query,
    required List<TaxonomyName> taxonomyNames,
    required OpenFoodFactsLanguage language,
    User? user,
    int size = 10,
    Fuzziness fuzziness = Fuzziness.none,
    UriProductHelper uriHelper = uriHelperFoodProd,
  }) async {
    query = query.trim();
    if (query.isEmpty) {
      throw Exception('Query cannot be empty!');
    }
    final List<String> taxonomyTags = <String>[];
    for (final TaxonomyName taxonomyName in taxonomyNames) {
      taxonomyTags.add(taxonomyName.offTag);
    }
    if (taxonomyTags.isEmpty) {
      throw Exception('Taxonomies cannot be empty!');
    }
    final Uri uri = uriHelper.getUri(
      path: '/autocomplete',
      forcedHost: _getHost(uriHelper),
      queryParameters: <String, dynamic>{
        'q': query,
        'taxonomy_names': taxonomyTags.join(','),
        'lang': language.offTag,
        'size': size.toString(),
        'fuzziness': fuzziness.offTag,
      },
    );
    final Response response = await HttpHelper().doGetRequest(
      uri,
      user: user,
      uriHelper: uriHelper,
    );
    HttpStatusException.check(response);
    return AutocompleteSearchResult.fromJson(
      HttpHelper().jsonDecode(utf8.decode(response.bodyBytes)),
    );
  }

  static const Map<String, String> _productFieldToIndexField = <String, String>{
    'nutrition_grade_fr': 'nutriscore_grade',
    'countries_tags': 'countries',
    'brands_tags': 'brands',
    'stores_tags': 'stores',
    'allergens_tags': 'allergens',
    'categories_tags': 'categories',
    'labels_tags': 'labels',
  };

  static String _escapeLuceneValue(String value) =>
      value.replaceAll('\\', '\\\\').replaceAll('"', '\\"');

  /// Searches products on the Search-a-licious GET `/search` endpoint.
  ///
  /// Throws if [query] is blank (including empty [countriesTags]) and [sortBy]
  /// is null.
  ///
  /// When [fields] is omitted, empty, or contains [ProductField.ALL], the full
  /// hit document is returned.
  /// [fields] accepts `Product.fromJson` field names and translates
  /// `nutrition_grade_fr` → `nutriscore_grade`, `countries_tags` → `countries`,
  /// `brands_tags` → `brands`, `stores_tags` → `stores`,
  /// `allergens_tags` → `allergens`, `categories_tags` → `categories`, and
  /// `labels_tags` → `labels`; unknown names pass through unchanged.
  ///
  /// [facets] expects Search-a-licious index field names (for example
  /// `'brands'` and `'categories'`, not `'brands_tags'` or `'categories_tags'`).
  ///
  /// When [countriesTags] is provided, each tag is quoted as `countries:"tag"`
  /// with backslashes and quotes escaped so colons are not parsed as Lucene
  /// field separators. Multiple countries are combined with `OR` inside
  /// parentheses, and a non-empty [query] is wrapped in parentheses only when
  /// country clauses are present.
  ///
  /// [indexId] is kept as a raw string because only the `'off'` index exists on
  /// the public service and any other value returns HTTP 422.
  ///
  /// Returned [Product] hits leave `countries`, `categories`, `labels`,
  /// `origins`, `manufacturingPlaces`, `traces`, `embCodes`,
  /// `novaGroupsMarkers`, `packagings`, and `selectedImages` null because
  /// Search-a-licious sends incompatible shapes; tag lists are mapped to
  /// `countriesTags`, `categoriesTags`, `labelsTags`, `statesTags`, and
  /// `tracesTags`, and images remain available via `image_front_url` and
  /// `image_front_small_url`. `attribute_groups` is never returned even when
  /// requested, so `Product.attributeGroups` is always null and
  /// `MatchedProductV2` scores that depend on it cannot be computed from these
  /// hits (an endpoint limitation the client cannot work around).
  static Future<SearchaliciousResult> search({
    String? query,
    List<OpenFoodFactsLanguage>? languages,
    int page = 1,
    int pageSize = 20,
    List<ProductField>? fields,
    String? sortBy,
    List<String>? facets,
    List<String>? countriesTags,
    bool boostPhrase = false,
    String? indexId,
    User? user,
    UriProductHelper uriHelper = uriHelperFoodProd,
  }) async {
    final String trimmedQuery = query?.trim() ?? '';
    final String? trimmedSortBy = sortBy?.trim();
    final List<String> countryClauses = <String>[
      if (countriesTags != null)
        for (final String tag in countriesTags)
          if (tag.trim().isNotEmpty)
            'countries:"${_escapeLuceneValue(tag.trim())}"',
    ];
    String? queryClause;
    if (trimmedQuery.isNotEmpty) {
      queryClause = countryClauses.isEmpty ? trimmedQuery : '($trimmedQuery)';
    }
    final List<String> queryParts = <String>[
      ?queryClause,
      if (countryClauses.length == 1)
        countryClauses.single
      else if (countryClauses.length > 1)
        '(${countryClauses.join(' OR ')})',
    ];
    if (queryParts.isEmpty &&
        (trimmedSortBy == null || trimmedSortBy.isEmpty)) {
      throw Exception('Query cannot be empty when sortBy is null!');
    }
    final Map<String, dynamic> queryParameters = <String, dynamic>{
      if (queryParts.isNotEmpty) 'q': queryParts.join(' '),
      if (languages != null && languages.isNotEmpty)
        'langs': languages
            .map((OpenFoodFactsLanguage language) => language.offTag)
            .join(','),
      'page': page.toString(),
      'page_size': pageSize.toString(),
      if (fields != null &&
          fields.isNotEmpty &&
          !fields.any((ProductField field) => field == ProductField.ALL))
        'fields':
            convertFieldsToStrings(
                  fields,
                  languages ?? const <OpenFoodFactsLanguage>[],
                )
                .map(
                  (String field) => _productFieldToIndexField[field] ?? field,
                )
                .join(','),
      if (trimmedSortBy != null && trimmedSortBy.isNotEmpty)
        'sort_by': trimmedSortBy,
      if (facets != null && facets.isNotEmpty) 'facets': facets.join(','),
      'boost_phrase': boostPhrase.toString(),
      'index_id': ?indexId,
    };
    final Uri uri = uriHelper.getUri(
      path: '/search',
      forcedHost: _getHost(uriHelper),
      queryParameters: queryParameters,
      // /search rejects unknown query parameters (such as app_name and
      // app_version) with HTTP 422, unlike /autocomplete.
      addUserAgentParameters: false,
    );
    final Response response = await HttpHelper().doGetRequest(
      uri,
      user: user,
      uriHelper: uriHelper,
    );
    HttpStatusException.check(response);
    return SearchaliciousResult.fromJson(
      HttpHelper().jsonDecode(utf8.decode(response.bodyBytes)),
    );
  }
}
