import 'dart:developer';

import 'package:bandar_motor/app/product/cubits/sparepart_state.dart';
import 'package:bandar_motor/app/product/sparepart_service.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/models/sparepart_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SparepartCubit extends Cubit<SparepartState> {
  SparepartCubit() : super(SparepartInitial());

  onLoadSparepart(BuildContext context,
      {SparepartPaginationModel? currentData,
      String search = '',
      String? categoryId,
      Function(bool)? onLoadingCallback}) {
    if (currentData == null) {
      emit(SparepartLoading());
      SparepartService.fetchSparepart(context,
              search: search, page: '1', categoryId: categoryId)
          .then((value) {
        if (value.status == RequestStatus.successRequest) {
          emit(SparepartLoaded(value.data));
        } else {
          emit(SparepartFailed());
        }
      });
    } else {
      if (currentData.page < currentData.lastPage) {
        if (onLoadingCallback != null) {
          onLoadingCallback(true);
        }
        SparepartService.fetchSparepart(context,
                page: (currentData.page + 1).toString())
            .then((value) {
          if (onLoadingCallback != null) {
            onLoadingCallback(false);
          }

          if (value.status == RequestStatus.successRequest) {
            SparepartPaginationModel dataFinal = value.data;
            List<SparepartModel> dataProduct = currentData.data;
            dataProduct.addAll(value.data);
            dataFinal.data = dataProduct;

            emit(SparepartLoading());
            emit(SparepartLoaded(dataFinal));
          }
        });
      }
    }
  }

  onLoadDetailSparepart(BuildContext context,
      {required String id, Function(SparepartModel)? onDataReady}) {
    emit(SparepartLoading());
    SparepartService.fetchSparepartDetail(context, id: id).then((value) {
      if (value.status == RequestStatus.successRequest) {
        if (onDataReady != null) {
          onDataReady(value.data);
        }
        emit(SparepartDetailLoaded(value.data));
      } else {
        emit(SparepartFailed());
      }
    });
  }

  onLoadMySparepart(BuildContext context,
      {SparepartPaginationModel? currentData,
      String? categoryId,
      Function(bool)? onLoadingCallback}) {
    if (currentData == null) {
      emit(SparepartLoading());
      SparepartService.fetchMySparepart(context,
              page: '1', categoryId: categoryId)
          .then((value) {
        log(value.status.toString());
        if (value.status == RequestStatus.successRequest) {
          emit(SparepartLoaded(value.data));
        } else {
          emit(SparepartFailed());
        }
      });
    } else {
      if (currentData.page < currentData.lastPage) {
        if (onLoadingCallback != null) {
          onLoadingCallback(true);
        }
        SparepartService.fetchMySparepart(context,
                page: (currentData.page + 1).toString())
            .then((value) {
          if (onLoadingCallback != null) {
            onLoadingCallback(false);
          }

          if (value.status == RequestStatus.successRequest) {
            SparepartPaginationModel dataFinal = value.data;
            List<SparepartModel> dataProduct = currentData.data;
            dataProduct.addAll(value.data);
            dataFinal.data = dataProduct;

            emit(SparepartLoading());
            emit(SparepartLoaded(dataFinal));
          }
        });
      }
    }
  }
}
