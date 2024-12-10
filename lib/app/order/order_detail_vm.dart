import 'dart:convert';

import 'package:bandar_motor/app/cart/order_success_page.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/order_cubit.dart';
import 'package:bandar_motor/shared/models/order_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class OrderDetailVM extends BaseViewModel {
  OrderCubit orderCubit = OrderCubit();

  String getFinalAddress(String data) {
    try {
      Map<String, dynamic> dataRaw = json.decode(data);

      return dataRaw['address'];
    } catch (e) {
      try {
        List<dynamic> dataRaw = json.decode(data);

        return dataRaw[0];
      } catch (e) {
        return data;
      }
    }
  }

  onLoadDetailOrder(BuildContext context, String id, {bool isSeller = true}) {
    if (isSeller) {
      orderCubit.onLoadSellerDetailOrder(context, id);
    } else {
      orderCubit.onLoadDetailOrder(context, id);
    }
  }

  String getParsingAddress(String data) {
    try {
      Map<String, dynamic> dataRaw = json.decode(data);

      return dataRaw['address'];
    } catch (e) {
      try {
        List<dynamic> dataRaw = json.decode(data);

        return dataRaw[0];
      } catch (e) {
        return data;
      }
    }
  }

  Widget getButton(BuildContext context, OrderModel data) {
    if (data.status == 'pending') {
      return data.payment == null
          ? Container()
          : Container(
              padding: EdgeInsets.all(margin16),
              child: CustomButton(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) =>
                              OrderSuccessPage(data: data.payment!)));
                },
                title: 'Lakukan Pembayaran',
              ),
            );
    }

    return Container();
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
