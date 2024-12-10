import 'package:bandar_motor/shared/models/order_model.dart';

int orderCountMap(int status, List<OrderModel> data) {
  int totalCount = 0;

  for (var i = 0; i < data.length; i++) {
    if (status == 0 && data[i].status == 'pending') {
      totalCount = totalCount + 1;
    }
  }

  return totalCount;
}
