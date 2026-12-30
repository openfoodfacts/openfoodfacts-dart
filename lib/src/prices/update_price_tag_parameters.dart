import '../interface/json_object.dart';

/// Parameters for partially updating a price tag.
///
/// Unset (null) fields are omitted from the request body, so a linked price
/// cannot be cleared. An update with every field null is a no-op that still
/// returns true.
/// Changing [boundingBox] causes the server to re-run extraction.
///
/// cf. `PatchedPriceTagUpdate` in https://prices.openfoodfacts.org/api/docs
class UpdatePriceTagParameters extends JsonObject {
  UpdatePriceTagParameters({this.boundingBox, this.status, this.priceId}) {
    _validate();
  }

  /// Coordinates of the bounding box, in the format [y_min, x_min, y_max, x_max].
  ///
  /// Updating this field causes the server to re-run extraction.
  List<double>? boundingBox;

  /// Annotation status (0 deleted, 1 linked_to_price, 2 not_readable, 3 truncated, 4 not_price_tag, 5 no_barcode, 10 other).
  int? status;

  /// The price linked to this tag. Must belong to the same proof.
  int? priceId;

  void _validate() {
    if (boundingBox != null) {
      if (boundingBox!.length != 4) {
        throw ArgumentError.value(
          boundingBox,
          'boundingBox',
          'Must contain exactly 4 coordinates [y_min, x_min, y_max, x_max]',
        );
      }
      if (boundingBox!.any((double v) => !(v >= 0 && v <= 1))) {
        throw ArgumentError.value(
          boundingBox,
          'boundingBox',
          'All coordinates [y_min, x_min, y_max, x_max] must be between 0 and 1 inclusive',
        );
      }
      if (boundingBox![0] >= boundingBox![2] ||
          boundingBox![1] >= boundingBox![3]) {
        throw ArgumentError.value(
          boundingBox,
          'boundingBox',
          'Coordinates [y_min, x_min, y_max, x_max] must satisfy y_min < y_max and x_min < x_max',
        );
      }
    }
    if (priceId != null && priceId! <= 0) {
      throw ArgumentError.value(priceId, 'priceId', 'Must be greater than 0');
    }
  }

  @override
  Map<String, dynamic> toJson() {
    _validate();
    return <String, dynamic>{
      if (boundingBox != null) 'bounding_box': boundingBox,
      if (status != null) 'status': status,
      if (priceId != null) 'price_id': priceId,
    };
  }
}
