import '../per_size.dart';
import '../../utils/unit_helper.dart';

/// "Key" of a nutrition set.
class NutritionSetKey {
  const NutritionSetKey({
    required this.source,
    required this.preparation,
    required this.perSize,
    this.perQuantity,
    this.perUnit,
    this.lastUpdatedT,
  });

  /// Very very common [NutritionSetKey].
  static const NutritionSetKey standardNutritionSetKey = NutritionSetKey(
    source: NutritionSetKey.sourcePackaging,
    preparation: NutritionSetKey.preparationAsSold,
    perSize: PerSize.oneHundredGrams,
  );

  static const String sourcePackaging = "packaging";
  static const String sourceManufacturer = "manufacturer";
  static const String sourceEstimate = "estimate";

  static const String preparationAsSold = "as_sold";
  static const String preparationPrepared = "prepared";

  /// Source. Part of the key.
  ///
  /// Most probable value: [sourcePackaging].
  /// Other possible values: [sourceManufacturer], [sourceEstimate].
  final String source;

  /// Preparation. Part of the key.
  ///
  /// Most probable value: [preparationAsSold].
  /// Other possible value: [preparationPrepared].
  final String preparation;

  /// Per Size. Part of the key.
  final PerSize perSize;

  /// Per Quantity. Read-only: computed from Product.servingSize
  final num? perQuantity;

  /// Per Unit. Read-only: computed from Product.servingSize
  final Unit? perUnit;

  /// Last Update Timestamp. Read-only.
  final int? lastUpdatedT;

  @override
  String toString() =>
      'NutritionSetKey'
      '($source'
      ',$preparation'
      ',$perSize'
      ',$perQuantity'
      ',$perUnit'
      ',$lastUpdatedT'
      ')';
  static NutritionSetKey? fromJson(dynamic json) {
    if (json is! Map<String, dynamic>) {
      return null;
    }
    final PerSize? perSize = PerSize.fromOffTag(json['per']);
    if (perSize == null) {
      return null;
    }
    final dynamic preparation = json['preparation'];
    final dynamic source = json['source'];
    if (preparation is! String || source is! String) {
      return null;
    }
    final dynamic rawPerQuantity = json['per_quantity'];
    final num? perQuantity = rawPerQuantity is num
        ? rawPerQuantity
        : rawPerQuantity is String
        ? num.tryParse(rawPerQuantity)
        : null;
    final Unit? perUnit = UnitHelper.stringToUnit(json['per_unit']);
    final dynamic rawLastUpdatedT = json['last_updated_t'];
    final int? lastUpdatedT = rawLastUpdatedT is int
        ? rawLastUpdatedT
        : rawLastUpdatedT is String
        ? int.tryParse(rawLastUpdatedT)
        : null;
    return NutritionSetKey(
      perSize: perSize,
      perQuantity: perQuantity,
      perUnit: perUnit,
      preparation: preparation,
      source: source,
      lastUpdatedT: lastUpdatedT,
    );
  }

  /// Write-only.
  Map<String, dynamic> toJson() => {
    'per': perSize.offTag,
    'preparation': preparation,
    'source': source,
  };
}
