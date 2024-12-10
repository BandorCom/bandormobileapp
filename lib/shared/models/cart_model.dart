import 'package:bandar_motor/shared/models/courier_model.dart';
import 'package:bandar_motor/shared/models/sparepart_model.dart';
import 'package:bandar_motor/shared/models/user_model.dart';

class CartGroupingModel {
  late UserModel user;
  List<CartModel> data = [];

  CartGroupingModel({
    required this.user,
    required this.data,
  });
}

List<CartGroupingModel> groupingCart(List<CartModel> data) {
  List<CartGroupingModel> dataFinal = [];

  for (var i = 0; i < data.length; i++) {
    int? selectedIndex;
    for (var j = 0; j < dataFinal.length; j++) {
      if (dataFinal[j].user.id == data[i].data.seller.id) {
        selectedIndex = j;
      }
    }

    if (selectedIndex == null) {
      dataFinal
          .add(CartGroupingModel(user: data[i].data.seller, data: [data[i]]));
    } else {
      dataFinal[selectedIndex].data.add(data[i]);
    }
  }

  return dataFinal;
}

class CartModel {
  late String id;
  late SparepartModel data;
  late int qty;
  late bool isCheck;
  CourierModel? courierModel;

  CartModel.fromJson(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'];
    data = SparepartModel.fromJson(jsonMap['sparepart']);
    qty = jsonMap['qty'];
    isCheck = false;
  }
}
