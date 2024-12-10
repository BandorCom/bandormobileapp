import 'package:bandar_motor/app/cart/cart_service.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SellerOrderCubit extends Cubit<FetchState> {
  SellerOrderCubit() : super(FetchInitial());

  onLoadDataOrder(
    BuildContext context, {
    OrderDataLoaded? state,
    String? status,
    Function(bool)? loadingCallback,
  }) {
    emit(FetchLoading());
    CartService.getSellerOrder(context, status: status).then((value) {
      if (value.status == RequestStatus.successRequest) {
        emit(SellerOrderLoaded(value.data));
      } else {
        emit(FetchFailed());
      }
    });
  }
}
