import 'package:json_annotation/json_annotation.dart';

import '../interface/json_object.dart';
import '../model/product.dart';
import 'searchalicious_facet.dart';
import 'searchalicious_product_mapper.dart';

part 'searchalicious_result.g.dart';

/// Result of a Search-a-licious `/search` request.
@JsonSerializable()
class SearchaliciousResult extends JsonObject {
  /// Normalized product hits returned by `/search`.
  ///
  /// For Search-a-licious results, `countries`, `categories`, `labels`,
  /// `origins`, `manufacturingPlaces`, `traces`, `embCodes`,
  /// `novaGroupsMarkers`, `packagings`, and `selectedImages` come back null
  /// because the index returns incompatible shapes. Tag lists are exposed via
  /// `countriesTags`, `categoriesTags`, `labelsTags`, `statesTags`, and
  /// `tracesTags`, and images remain available through `image_front_url` and
  /// `image_front_small_url`. `attribute_groups` is never returned even when
  /// requested, so `Product.attributeGroups` is always null and
  /// `MatchedProductV2` scores that depend on it cannot be computed from these
  /// hits (an endpoint limitation the client cannot work around).
  @JsonKey(fromJson: _hitsFromJson)
  final List<Product>? hits;

  @JsonKey(fromJson: JsonObject.parseInt)
  final int? count;

  @JsonKey(fromJson: JsonObject.parseInt)
  final int? page;

  @JsonKey(name: 'page_size', fromJson: JsonObject.parseInt)
  final int? pageSize;

  @JsonKey(name: 'page_count', fromJson: JsonObject.parseInt)
  final int? pageCount;

  @JsonKey(name: 'is_count_exact', fromJson: JsonObject.parseBool)
  final bool? isCountExact;

  @JsonKey(fromJson: JsonObject.parseInt)
  final int? took;

  @JsonKey(name: 'timed_out', fromJson: JsonObject.parseBool)
  final bool? timedOut;

  @JsonKey(fromJson: _warningsFromJson)
  final List<String>? warnings;

  @JsonKey()
  final Map<String, SearchaliciousFacet>? facets;

  const SearchaliciousResult({
    this.hits,
    this.count,
    this.page,
    this.pageSize,
    this.pageCount,
    this.isCountExact,
    this.took,
    this.timedOut,
    this.warnings,
    this.facets,
  });

  static List<Product>? _hitsFromJson(List<dynamic>? json) => json
      ?.map(
        (dynamic e) => Product.fromJson(
          SearchaliciousProductMapper.normalizeHit(e as Map<String, dynamic>),
        ),
      )
      .toList();

  static List<String>? _warningsFromJson(dynamic value) =>
      value is List ? value.whereType<String>().toList() : null;

  factory SearchaliciousResult.fromJson(Map<String, dynamic> json) =>
      _$SearchaliciousResultFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SearchaliciousResultToJson(this);
}
