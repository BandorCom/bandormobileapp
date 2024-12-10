import 'package:bandar_motor/app/cart/cart_service.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/models/order_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderCubit extends Cubit<FetchState> {
  OrderCubit() : super(FetchInitial());

  onLoadDetailOrder(BuildContext context, String id) {
    emit(FetchLoading());
    CartService.getDetailOrder(context, id: id).then((value) {
      if (value.status == RequestStatus.successRequest) {
        emit(OrderDetailLoaded(value.data));
      } else {
        emit(FetchLoading());
      }
    });
  }

  onLoadSellerDetailOrder(BuildContext context, String id) {
    emit(FetchLoading());
    CartService.getSellerDetailOrder(context, id: id).then((value) {
      if (value.status == RequestStatus.successRequest) {
        emit(OrderDetailLoaded(value.data));
      } else {
        emit(FetchLoading());
      }
    });
  }

  onLoadDataOrder(BuildContext context,
      {OrderDataLoaded? state,
      Function(bool)? loadingCallback,
      String status = 'pending'}) {
    if (state == null) {
      emit(FetchLoading());
      CartService.getOrder(context, status: status).then((value) {
        if (value.status == RequestStatus.successRequest) {
          emit(OrderDataLoaded(value.data));
        } else {
          emit(FetchFailed());
        }
      });
    } else {
      loadingCallback!(true);
      CartService.getOrder(context,
              page: (state.data.page + 1).toString(), status: status)
          .then((value) {
        loadingCallback(false);
        if (value.status == RequestStatus.successRequest) {
          OrderPaginationModel dataFinal = value.data;
          List<OrderModel> dataListFinal = state.data.data;
          dataListFinal.addAll(dataFinal.data);
          dataFinal.data = dataListFinal;

          emit(FetchLoading());
          emit(OrderDataLoaded(dataFinal));
        }
      });
    }
  }
}
