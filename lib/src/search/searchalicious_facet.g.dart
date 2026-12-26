// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'searchalicious_facet.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchaliciousFacet _$SearchaliciousFacetFromJson(Map<String, dynamic> json) =>
    SearchaliciousFacet(
      name: json['name'] as String?,
      items: (json['items'] as List<dynamic>?)
          ?.map(
            (e) => SearchaliciousFacetItem.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      countErrorMargin: JsonObject.parseInt(json['count_error_margin']),
    );

Map<String, dynamic> _$SearchaliciousFacetToJson(
  SearchaliciousFacet instance,
) => <String, dynamic>{
  'name': instance.name,
  'items': instance.items,
  'count_error_margin': instance.countErrorMargin,
};

SearchaliciousFacetItem _$SearchaliciousFacetItemFromJson(
  Map<String, dynamic> json,
) => SearchaliciousFacetItem(
  key: json['key'] as String,
  name: json['name'] as String?,
  count: JsonObject.parseInt(json['count']),
  selected: JsonObject.parseBool(json['selected']),
);

Map<String, dynamic> _$SearchaliciousFacetItemToJson(
  SearchaliciousFacetItem instance,
) => <String, dynamic>{
  'key': instance.key,
  'name': instance.name,
  'count': instance.count,
  'selected': instance.selected,
};
