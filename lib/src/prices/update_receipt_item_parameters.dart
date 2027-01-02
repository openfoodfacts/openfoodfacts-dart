import '../interface/json_object.dart';

/// Parameters for partially updating a receipt item.
///
/// Unset (null) fields are omitted from the request body, so a linked price
/// cannot be cleared. An update with every field null is a no-op that still
/// returns true.
///
/// cf. `PatchedReceiptItemUpdate` in https://prices.openfoodfacts.org/api/docs
class UpdateReceiptItemParameters extends JsonObject {
  UpdateReceiptItemParameters({
    this.proofId,
    this.priceId,
    this.order,
    this.predictedData,
    this.status,
    this.schemaVersion,
    this.proofPrediction,
  }) {
    _validate();
  }

  /// The proof this receipt item belongs to. Must be of type `RECEIPT`.
  int? proofId;

  /// The price linked to this receipt item. Must belong to the same proof.
  int? priceId;

  /// The order of the item in the receipt. Item on top is 1.
  /// Order 0 is accepted by the server but means nothing.
  int? order;

  /// The predicted data JSON object of the receipt item.
  Map<String, dynamic>? predictedData;

  /// The status of the receipt item (0 or 1 only; 0 is only meaningful once a price is unlinked).
  /// Use `OpenPricesAPIClient.deleteReceiptItem` to remove a receipt item.
  int? status;

  /// The schema version of the predicted data (max 20 characters).
  String? schemaVersion;

  /// The proof prediction used to create this receipt item. Must belong to the same proof.
  int? proofPrediction;

  void _validate() {
    if (proofId != null && proofId! <= 0) {
      throw ArgumentError.value(proofId, 'proofId', 'Must be greater than 0');
    }
    if (priceId != null && priceId! <= 0) {
      throw ArgumentError.value(priceId, 'priceId', 'Must be greater than 0');
    }
    if (order != null && order! < 0) {
      throw ArgumentError.value(order, 'order', 'Must be non-negative');
    }
    if (status != null && status != 0 && status != 1) {
      throw ArgumentError.value(status, 'status', 'Must be null, 0, or 1');
    }
    if (priceId != null && status == 0) {
      throw ArgumentError.value(
        status,
        'status',
        'Cannot be 0 when priceId is set',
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
      if (proofId != null) 'proof_id': proofId,
      if (priceId != null) 'price_id': priceId,
      if (order != null) 'order': order,
      if (predictedData != null) 'predicted_data': predictedData,
      if (status != null) 'status': status,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (proofPrediction != null) 'proof_prediction': proofPrediction,
    };
  }
}
