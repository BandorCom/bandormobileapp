import 'dart:async';

import 'package:bandar_motor/app/cart/cubits/cart_cubit.dart';
import 'package:bandar_motor/app/cart/cubits/cart_state.dart';
import 'package:bandar_motor/app/cart/order_confirmation_page.dart';
import 'package:bandar_motor/shared/functions/yes_or_no_dialog.dart';
import 'package:bandar_motor/shared/models/cart_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class CartVM extends BaseViewModel {
  List<String> dataUpdate = [];
  bool isUpdate = false;
  int updateTime = 0;
  late Timer timerData;

  onContinue(BuildContext context) {
    List<CartGroupingModel> dataFinal = [];

    CartState state = BlocProvider.of<CartCubit>(context).state;
    if (state is CartLoaded) {
      for (var i = 0; i < state.data.length; i++) {
        CartGroupingModel data = state.data[i];
        for (var j = 0; j < data.data.length; j++) {
          if (!data.data[j].isCheck) {
            data.data.removeAt(j);
          }
        }

        if (data.data.isNotEmpty) {
          dataFinal.add(data);
        }
      }
    }

    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (_) => OrderConfirmationPage(
                  data: dataFinal,
                )));
  }

  onInitPage(
    BuildContext context,
  ) {
    timerData = Timer.periodic(const Duration(seconds: 1), (callback) {
      if (isUpdate) {
        updateTime = updateTime - 1;
        if (updateTime == 0) {
          BlocProvider.of<CartCubit>(context).onUpdateBulk(context, dataUpdate);

          isUpdate = false;
          dataUpdate = [];
          updateTime = 0;
        }
      }
    });
  }

  onChangeDataCheck(BuildContext context,
      {required bool value,
      required int indexGrouping,
      required int index,
      required List<CartGroupingModel> data}) {
    List<CartGroupingModel> dataFinal = data;
    dataFinal[indexGrouping].data[index].isCheck = value;

    BlocProvider.of<CartCubit>(context).onLoadNewData(dataFinal);
  }

  bool statusGroupingCart(CartGroupingModel data) {
    List<bool> dataFinal = List.generate(data.data.length, (index) {
      return data.data[index].isCheck;
    });

    return !dataFinal.contains(false);
  }

  bool statusAllGroupingCart(List<CartGroupingModel> data) {
    List<bool> dataFinal = List.generate(data.length, (index) {
      return statusGroupingCart(data[index]);
    });

    return !dataFinal.contains(false);
  }

  onChangeGroupingData(BuildContext context,
      {required bool value,
      required int index,
      required List<CartGroupingModel> data}) {
    List<CartGroupingModel> dataFinal = data;
    for (var i = 0; i < dataFinal[index].data.length; i++) {
      dataFinal[index].data[i].isCheck = value;
    }
    BlocProvider.of<CartCubit>(context).onLoadNewData(dataFinal);
  }

  onChangeAllGroupingData(
      BuildContext context, bool value, List<CartGroupingModel> data) {
    for (var i = 0; i < data.length; i++) {
      onChangeGroupingData(context, value: value, index: i, data: data);
    }
  }

  onDelete(BuildContext context, String id) {
    yesOrNoDialog(
      context,
      title: 'Hapus Dari Keranjang',
      desc: 'Apakah Anda yakin untuk menghapus prdouk dari keranjang',
    ).then((value) {
      if (value) {
        BlocProvider.of<CartCubit>(context).onDeleteCart(context, id);
      }
    });
  }

  onUpdateQty(BuildContext context,
      {required int value,
      required int indexGrouping,
      required int index,
      required List<CartGroupingModel> data}) {
    List<CartGroupingModel> dataFinal = data;
    dataFinal[indexGrouping].data[index].qty = value;

    if (!dataUpdate.contains(data[indexGrouping].data[index].data.id)) {
      dataUpdate.add(data[indexGrouping].data[index].data.id);
    }

    isUpdate = true;
    updateTime = 2;

    BlocProvider.of<CartCubit>(context).onLoadNewData(dataFinal);
  }
}
