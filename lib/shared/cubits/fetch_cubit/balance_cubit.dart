import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/api/services/fetch_service.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BalanceCubit extends Cubit<FetchState> {
  BalanceCubit() : super(FetchInitial());

  onLoadDataBalance(BuildContext context) {
    emit(FetchLoading());
    FetchService.fetchBalance(context).then((value) {
      if (value.status == RequestStatus.successRequest) {
        emit(BalanceLoaded(value.data));
      } else {
        emit(FetchFailed());
      }
    });
  }
}
