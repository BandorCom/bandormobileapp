import 'package:bandar_motor/app/cart/cart_service.dart';
import 'package:bandar_motor/app/cart/cubits/cart_state.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/models/cart_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  onUpdateBulk(BuildContext context, List<String> listId) {
    CartState state = this.state;
    if (state is CartLoaded) {
      for (var i = 0; i < state.data.length; i++) {
        for (var j = 0; j < state.data[i].data.length; j++) {
          if (listId.contains(state.data[i].data[j].data.id)) {
            CartService.updateCart(context,
                id: state.data[i].data[j].id,
                qty: state.data[i].data[j].qty.toString());
          }
        }
      }
    }
  }

  double getTotalChecked() {
    CartState state = this.state;
    if (state is CartLoaded) {
      double finalData = 0;
      for (var i = 0; i < state.data.length; i++) {
        for (var j = 0; j < state.data[i].data.length; j++) {
          if (state.data[i].data[j].isCheck) {
            finalData = finalData +
                (state.data[i].data[j].qty * state.data[i].data[j].data.price);
          }
        }
      }

      return finalData;
    } else {
      return 0;
    }
  }

  onDeleteCart(BuildContext context, String id) {
    CartService.deleteCart(context, id: id).then((value) {
      if (value.status == RequestStatus.successRequest) {
        showSnackbar(context,
            title: 'Hapus Keranjang',
            message: 'Berhasil menghapus produk dari keranjang',
            customColor: Colors.green);
        onLoadCart(context);
      } else {
        showSnackbar(context,
            title: 'Hapus Keranjang',
            message: 'Gagal menghapus keranjang, silahkan coba lagi',
            customColor: Colors.orange);
      }
    });
  }

  onLoadNewData(List<CartGroupingModel> data) {
    emit(CartLoading());
    emit(CartLoaded(data));
  }

  onLoadCart(BuildContext context) {
    emit(CartLoading());
    CartService.listCart(
      context,
    ).then((value) {
      if (value.status == RequestStatus.successRequest) {
        emit(CartLoaded(value.data));
      } else {
        emit(CartFailed());
      }
    });
  }
}
