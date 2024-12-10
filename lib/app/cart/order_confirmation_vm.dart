import 'dart:convert';

import 'package:bandar_motor/app/address/address_list_page.dart';
import 'package:bandar_motor/app/cart/cart_service.dart';
import 'package:bandar_motor/app/cart/order_success_page.dart';
import 'package:bandar_motor/app/cart/payment_picker_page.dart';
import 'package:bandar_motor/app/cart/widgets/delivery_method_widget.dart';
import 'package:bandar_motor/app/home/pages/home_page.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/models/address_model.dart';
import 'package:bandar_motor/shared/models/cart_model.dart';
import 'package:bandar_motor/shared/models/courier_model.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:stacked/stacked.dart';

class OrderConfirmationVM extends BaseViewModel {
  AddressModel? selectedAddress;

  List<CartGroupingModel> dataCart = [];

  FetchCubit deliveryOptionCubit = FetchCubit();

  onInitData(List<CartGroupingModel> data) {
    dataCart = data;
    notifyListeners();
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

  onLoadDataRates(BuildContext context, List<CartGroupingModel> data) {
    List<CartModel> dataFinalCart = [];
    for (var i = 0; i < data.length; i++) {
      for (var j = 0; j < data[i].data.length; j++) {
        dataFinalCart.add(data[i].data[j]);
      }
    }

    Map<String, dynamic> dataFinal = {
      'items': List.generate(dataFinalCart.length, (index) {
        return {
          'product_id': dataFinalCart[index].data.id,
          'qty': dataFinalCart[index].qty.toString()
        };
      })
    };

    deliveryOptionCubit.onLoadDataRates(context, dataFinal);
  }

  double getSubtotal(List<CartGroupingModel> data) {
    double total = 0;

    for (var i = 0; i < data.length; i++) {
      for (var j = 0; j < data[i].data.length; j++) {
        total = total + (data[i].data[j].qty * data[i].data[j].data.price);
      }
    }

    return total;
  }

  double getDeliverFee(List<CartGroupingModel> data) {
    double deliveryFee = 0;
    for (var i = 0; i < data.length; i++) {
      for (var j = 0; j < data[i].data.length; j++) {
        if (data[i].data[j].courierModel != null) {
          deliveryFee = deliveryFee = data[i].data[j].courierModel!.price;
        }
      }
    }
    return deliveryFee;
  }

  double getTotal(List<CartGroupingModel> data) {
    double subtotal = getSubtotal(data);
    double tax = subtotal * 0.11;
    double applicationFee = subtotal * 0.05;

    double deliveryFee = getDeliverFee(data);

    return subtotal + tax + applicationFee + deliveryFee;
  }

  onPickAddress(BuildContext context) async {
    AddressModel? result = await Navigator.push(
        context,
        MaterialPageRoute(
            builder: (_) => const AddressListPage(
                  isPicker: true,
                )));

    if (result != null) {
      selectedAddress = result;
      notifyListeners();
    }
  }

  onPickDeliveryMethod(
      BuildContext context, int indexGrouping, int indexData) async {
    FetchState state = deliveryOptionCubit.state;
    if (state is! CourierDataLoaded) {
      onLoadDataRates(context, dataCart);
    }

    CourierModel? result = await showModalBottomSheet(
        context: context,
        backgroundColor: !isDarkTheme(context) ? Colors.white : Colors.black87,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        builder: (context) {
          return DeliveryMethodWidget(
            courierCubit: deliveryOptionCubit,
          );
        });

    if (result != null) {
      dataCart[indexGrouping].data[indexData].courierModel = result;

      notifyListeners();
    }
  }

  onSubmit(BuildContext context, List<CartGroupingModel> data) async {
    bool isCanContinue = true;

    for (var i = 0; i < data.length; i++) {
      for (var j = 0; j < data[i].data.length; j++) {
        if (data[i].data[j].courierModel == null) {
          isCanContinue = false;
        }
      }
    }

    if (!isCanContinue) {
      showSnackbar(context,
          title: 'Pemesanan',
          message: 'Mohon memilih metode pengiriman',
          customColor: Colors.orange);
    } else {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_) => PaymentPickerPage(
                    model: this,
                    dataCart: data,
                  )));
    }
  }

  onDoOrder(BuildContext context, List<CartGroupingModel> data,
      Map<String, dynamic> payment) {
    List<CartModel> dataFinalCart = [];
    for (var i = 0; i < data.length; i++) {
      for (var j = 0; j < data[i].data.length; j++) {
        dataFinalCart.add(data[i].data[j]);
      }
    }
    EasyLoading.show();
    CartService.checkout(context,
            listCourier: List.generate(dataFinalCart.length, (index) {
              return dataFinalCart[index].courierModel!;
            }),
            listCartId: List.generate(dataFinalCart.length, (index) {
              return dataFinalCart[index].id;
            }),
            userShippingId: selectedAddress!.id,
            paymentMethod: payment)
        .then((value) {
      EasyLoading.dismiss();
      if (value.status == RequestStatus.successRequest) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const HomePage()),
          (route) => false,
        );
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => OrderSuccessPage(
                      data: value.data,
                    )));
        showSnackbar(context,
            title: 'Checkout',
            message: 'Berhasil checkout, silahkan lakukan pembayaran',
            customColor: Colors.green);
      } else {
        showSnackbar(context,
            title: 'Checkout',
            message: 'Gagal melakukan checkout silahkan coba lagi',
            customColor: Colors.orange);
      }
    });
  }
}
