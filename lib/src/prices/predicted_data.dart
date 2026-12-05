/// Prediction data helper for a receipt item.
///
/// Wraps a raw [dynamic] value (typically a [Map] from the prices server)
/// and provides safe typed accessors.
class PredictedData {
  const PredictedData(this.map);

  /// The raw underlying value from the server.
  ///
  /// Typically a [Map], but stored as [dynamic] to defensively handle
  /// unexpected server response shapes without runtime errors.
  final dynamic map;

  /// Returns the string value for [tag], or `null` if [map] is not a [Map],
  /// the key is missing, or the value is not a [String].
  String? getString(String tag) {
    if (map is! Map) {
      return null;
    }
    final dynamic value = map[tag];
    if (value is String) {
      return value;
    }
    return null;
  }

  /// Returns the numeric value for [tag], or `null` if [map] is not a [Map],
  /// the key is missing, or the value is not a [num].
  num? getNum(String tag) {
    if (map is! Map) {
      return null;
    }
    final dynamic value = map[tag];
    if (value is num) {
      return value;
    }
    return null;
  }

  /// Returns the predicted price of the receipt item, or `null` if not available.
  num? getPrice() => getNum('price');
}
