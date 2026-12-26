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

  /// Searches products on the Search-a-licious GET `/search` endpoint.
  ///
  /// Throws if [query] is blank (including empty [countriesTags]) and [sortBy]
  /// is null.
  ///
  /// When [fields] is omitted or empty, the full hit document is returned.
  ///
  /// [facets] expects Search-a-licious index field names (for example
  /// `'brands'` and `'categories'`, not `'brands_tags'` or `'categories_tags'`).
  ///
  /// When [countriesTags] is provided, each tag is quoted as `countries:"tag"`
  /// so colons are not parsed as Lucene field separators. Multiple countries
  /// are combined with `OR` inside parentheses.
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
  /// `image_front_small_url`.
  static Future<SearchaliciousResult> search({
    final String? query,
    final List<OpenFoodFactsLanguage>? languages,
    final int page = 1,
    final int pageSize = 20,
    final List<ProductField>? fields,
    final String? sortBy,
    final List<String>? facets,
    final List<String>? countriesTags,
    final bool boostPhrase = false,
    final String? indexId,
    final User? user,
    final UriProductHelper uriHelper = uriHelperFoodProd,
  }) async {
    final String trimmedQuery = query?.trim() ?? '';
    final String? trimmedSortBy = sortBy?.trim();
    final List<String> countryClauses = <String>[
      if (countriesTags != null)
        for (final String tag in countriesTags)
          if (tag.trim().isNotEmpty) 'countries:"${tag.trim()}"',
    ];
    final List<String> queryParts = <String>[
      if (trimmedQuery.isNotEmpty) trimmedQuery,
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
            .map((final OpenFoodFactsLanguage language) => language.offTag)
            .join(','),
      'page': page.toString(),
      'page_size': pageSize.toString(),
      if (fields != null && fields.isNotEmpty)
        'fields': convertFieldsToStrings(
          fields,
          languages ?? const <OpenFoodFactsLanguage>[],
        ).join(','),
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
