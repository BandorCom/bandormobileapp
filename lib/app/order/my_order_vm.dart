import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/order_cubit.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class MyOrderVM extends BaseViewModel {
  int selectedIndex = 0;
  bool isLoading = false;

  onChangeIndex(BuildContext context, int value) {
    selectedIndex = value;

    BlocProvider.of<OrderCubit>(context).onLoadDataOrder(context,
        status: selectedIndex == 0
            ? 'pending'
            : selectedIndex == 1
                ? 'paid'
                : selectedIndex == 2
                    ? 'processing'
                    : selectedIndex == 3
                        ? 'delivered'
                        : 'canceled');

    notifyListeners();
  }

  onLoadMore(BuildContext context, OrderDataLoaded state) {
    BlocProvider.of<OrderCubit>(context).onLoadDataOrder(context, state: state,
        loadingCallback: (value) {
      isLoading = value;
      notifyListeners();
    });
  }

  Widget getOrderLabel(String status) {
    String finalLabel = '';
    Color finalColor = Colors.orange;

    if (status == 'pending') {
      finalLabel = 'Menunggu Pembayaran';
      finalColor = Colors.orange;
    } else if (status == 'paid') {
      finalLabel = 'Dibayar';
      finalColor = Colors.blue;
    } else if (status == 'processing') {
      finalLabel = 'Diproses';
      finalColor = primaryColor;
    } else if (status == 'canceled') {
      finalLabel = 'Dibatalkan';
      finalColor = Colors.red;
    }

    return Container(
      padding: EdgeInsets.symmetric(vertical: margin4, horizontal: margin8),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8), color: finalColor),
      child: Text(
        finalLabel,
        style: mainBody5.copyWith(
            color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }
}
