// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'searchalicious_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchaliciousResult _$SearchaliciousResultFromJson(
  Map<String, dynamic> json,
) => SearchaliciousResult(
  hits: SearchaliciousResult._hitsFromJson(json['hits'] as List?),
  count: JsonObject.parseInt(json['count']),
  page: JsonObject.parseInt(json['page']),
  pageSize: JsonObject.parseInt(json['page_size']),
  pageCount: JsonObject.parseInt(json['page_count']),
  isCountExact: JsonObject.parseBool(json['is_count_exact']),
  took: JsonObject.parseInt(json['took']),
  timedOut: JsonObject.parseBool(json['timed_out']),
  warnings: (json['warnings'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  facets: (json['facets'] as Map<String, dynamic>?)?.map(
    (k, e) =>
        MapEntry(k, SearchaliciousFacet.fromJson(e as Map<String, dynamic>)),
  ),
);

Map<String, dynamic> _$SearchaliciousResultToJson(
  SearchaliciousResult instance,
) => <String, dynamic>{
  'hits': instance.hits,
  'count': instance.count,
  'page': instance.page,
  'page_size': instance.pageSize,
  'page_count': instance.pageCount,
  'is_count_exact': instance.isCountExact,
  'took': instance.took,
  'timed_out': instance.timedOut,
  'warnings': instance.warnings,
  'facets': instance.facets,
};
