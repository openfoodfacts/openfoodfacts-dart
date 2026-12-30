import '../interface/json_object.dart';

/// Parameters for creating a price tag.
///
/// [proofId] and [boundingBox] are required.
///
/// cf. `PriceTagCreate` in https://prices.openfoodfacts.org/api/docs
class CreatePriceTagParameters extends JsonObject {
  CreatePriceTagParameters({
    required this.proofId,
    required this.boundingBox,
    this.status,
    this.priceId,
  }) {
    _validate();
  }

  /// The proof this price tag belongs to. Must be of type `PRICE_TAG`. Required.
  int proofId;

  /// Coordinates of the bounding box, in the format [y_min, x_min, y_max, x_max]. Required.
  List<double> boundingBox;

  /// Annotation status (0 deleted, 1 linked_to_price, 2 not_readable, 3 truncated, 4 not_price_tag, 5 no_barcode, 10 other). Optional.
  int? status;

  /// The price linked to this tag. Must belong to the same proof. Optional.
  int? priceId;

  void _validate() {
    if (proofId <= 0) {
      throw ArgumentError.value(proofId, 'proofId', 'Must be greater than 0');
    }
    if (boundingBox.length != 4) {
      throw ArgumentError.value(
        boundingBox,
        'boundingBox',
        'Must contain exactly 4 coordinates [y_min, x_min, y_max, x_max]',
      );
    }
    if (boundingBox.any((double v) => !(v >= 0 && v <= 1))) {
      throw ArgumentError.value(
        boundingBox,
        'boundingBox',
        'All coordinates [y_min, x_min, y_max, x_max] must be between 0 and 1 inclusive',
      );
    }
    if (boundingBox[0] >= boundingBox[2] || boundingBox[1] >= boundingBox[3]) {
      throw ArgumentError.value(
        boundingBox,
        'boundingBox',
        'Coordinates [y_min, x_min, y_max, x_max] must satisfy y_min < y_max and x_min < x_max',
      );
    }
    if (priceId != null && priceId! <= 0) {
      throw ArgumentError.value(priceId, 'priceId', 'Must be greater than 0');
    }
  }

  @override
  Map<String, dynamic> toJson() {
    _validate();
    return <String, dynamic>{
      'proof_id': proofId,
      'bounding_box': boundingBox,
      if (status != null) 'status': status,
      if (priceId != null) 'price_id': priceId,
    };
  }
}
