class BankModel {
  late String id;
  late String accountNumber;
  late String name;
  late String bankName;

  BankModel.fromJson(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'];
    accountNumber = jsonMap['account_number'];
    name = jsonMap['account_holder_name'];
    bankName = jsonMap['bank_name'];
  }
}
