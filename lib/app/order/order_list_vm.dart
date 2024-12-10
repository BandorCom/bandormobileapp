import 'package:bandar_motor/shared/cubits/fetch_cubit/seller_order_cubit.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class OrderListVM extends BaseViewModel {
  SellerOrderCubit orderCubit = SellerOrderCubit();

  onChangeIndex(BuildContext context, int value) {
    orderCubit.onLoadDataOrder(context,
        status: value == 0
            ? 'need_confirmation'
            : value == 1
                ? 'to_be_prepared'
                : value == 2
                    ? 'to_be_delivered'
                    : 'delivered');
  }
}
