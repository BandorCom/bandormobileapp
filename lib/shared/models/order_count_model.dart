class OrderCountModel {
  late int needConfirmation;
  late int tobePrepared;
  late int tobeDelivered;
  late int delivered;

  OrderCountModel.fromJson(Map<String, dynamic> jsonMap) {
    needConfirmation = jsonMap['needConfirmation'];
    tobePrepared = jsonMap['tobePrepared'];
    tobeDelivered = jsonMap['tobeDelivered'];
    delivered = jsonMap['delivered'];
  }
}
