import 'package:json_annotation/json_annotation.dart';

import '../interface/json_object.dart';

part 'searchalicious_facet.g.dart';

/// Facet returned by a Search-a-licious `/search` response.
@JsonSerializable()
class SearchaliciousFacet extends JsonObject {
  @JsonKey()
  final String? name;

  @JsonKey()
  final List<SearchaliciousFacetItem>? items;

  @JsonKey(name: 'count_error_margin', fromJson: JsonObject.parseInt)
  final int? countErrorMargin;

  const SearchaliciousFacet({this.name, this.items, this.countErrorMargin});

  factory SearchaliciousFacet.fromJson(Map<String, dynamic> json) =>
      _$SearchaliciousFacetFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SearchaliciousFacetToJson(this);
}

/// Single selectable bucket inside a [SearchaliciousFacet].
@JsonSerializable()
class SearchaliciousFacetItem extends JsonObject {
  @JsonKey()
  final String key;

  @JsonKey()
  final String? name;

  @JsonKey(fromJson: JsonObject.parseInt)
  final int? count;

  @JsonKey(fromJson: JsonObject.parseBool)
  final bool? selected;

  const SearchaliciousFacetItem({
    required this.key,
    this.name,
    this.count,
    this.selected,
  });

  factory SearchaliciousFacetItem.fromJson(Map<String, dynamic> json) =>
      _$SearchaliciousFacetItemFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SearchaliciousFacetItemToJson(this);
}
