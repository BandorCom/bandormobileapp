class PaymentInstructionModel {
  late String orderId;
  late String midtransOrderId;
  late double grossAmount;
  late String paymentType;
  late String expiryTime;
  late String id;
  late String createdAt;
  Map<String, dynamic>? paymentDetail;

  PaymentInstructionModel.fromJson(Map<String, dynamic> jsonMap) {
    orderId = jsonMap['order_id'];
    midtransOrderId = jsonMap['midtrans_order_id'];
    grossAmount = double.parse(jsonMap['gross_amount'].toString());
    paymentType = jsonMap['payment_type'];
    expiryTime = jsonMap['expiry_time'];
    id = jsonMap['id'];
    createdAt = jsonMap['created_at'];
    try {
      paymentDetail = jsonMap['payment_details'];
    } catch (e) {
      paymentDetail = null;
    }
  }
}
