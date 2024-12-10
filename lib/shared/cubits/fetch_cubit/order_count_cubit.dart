import 'package:bandar_motor/app/cart/cart_service.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderCountCubit extends Cubit<FetchState> {
  OrderCountCubit() : super(FetchInitial());

  onLoadCount(BuildContext context) {
    emit(FetchLoading());
    CartService.loadOrderCount(context).then((value) {
      if (value.status == RequestStatus.successRequest) {
        emit(OrderCountLoaded(value.data));
      } else {
        emit(FetchFailed());
      }
    });
  }
}
