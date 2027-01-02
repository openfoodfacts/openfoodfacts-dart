import '../interface/json_object.dart';

/// Parameters for creating a receipt item.
///
/// [proofId], [priceId], and [order] are required.
///
/// cf. `ReceiptItemCreate` in https://prices.openfoodfacts.org/api/docs
class CreateReceiptItemParameters extends JsonObject {
  CreateReceiptItemParameters({
    required this.proofId,
    required this.priceId,
    required this.order,
    this.predictedData,
    this.status,
    this.schemaVersion,
    this.proofPrediction,
  }) {
    _validate();
  }

  /// The proof this receipt item belongs to. Must be of type `RECEIPT`. Required.
  int proofId;

  /// The price linked to this receipt item. Must belong to the same proof. Required.
  int priceId;

  /// The order of the item in the receipt. Item on top is 1. Required.
  /// Order 0 is accepted by the server but means nothing.
  int order;

  /// The predicted data JSON object of the receipt item. Optional (defaults to `{}` on the server).
  Map<String, dynamic>? predictedData;

  /// The status of the receipt item. Optional.
  /// The server sets status to 1 (linked_to_price) when [priceId] is set and status is left null, and rejects any other status with 400 when [priceId] is set.
  int? status;

  /// The schema version of the predicted data (max 20 characters). Optional.
  String? schemaVersion;

  /// The proof prediction used to create this receipt item. Must belong to the same proof. Optional.
  int? proofPrediction;

  void _validate() {
    if (proofId <= 0) {
      throw ArgumentError.value(proofId, 'proofId', 'Must be greater than 0');
    }
    if (priceId <= 0) {
      throw ArgumentError.value(priceId, 'priceId', 'Must be greater than 0');
    }
    if (order < 0) {
      throw ArgumentError.value(order, 'order', 'Must be non-negative');
    }
    if (status != null && status != 1) {
      throw ArgumentError.value(
        status,
        'status',
        'Must be null or 1 because priceId is required',
      );
    }
    if (schemaVersion != null && schemaVersion!.length > 20) {
      throw ArgumentError.value(
        schemaVersion,
        'schemaVersion',
        'Must be at most 20 characters',
      );
    }
    if (proofPrediction != null && proofPrediction! <= 0) {
      throw ArgumentError.value(
        proofPrediction,
        'proofPrediction',
        'Must be greater than 0',
      );
    }
  }

  @override
  Map<String, dynamic> toJson() {
    _validate();
    return <String, dynamic>{
      'proof_id': proofId,
      'price_id': priceId,
      'order': order,
      if (predictedData != null) 'predicted_data': predictedData,
      if (status != null) 'status': status,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (proofPrediction != null) 'proof_prediction': proofPrediction,
    };
  }
}
