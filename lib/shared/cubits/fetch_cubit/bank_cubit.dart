import 'package:bandar_motor/app/profile/services/bank_service.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BankCubit extends Cubit<FetchState> {
  BankCubit() : super(FetchInitial());

  onLoadDataBank(BuildContext context) {
    emit(FetchLoading());
    BankService.listBank(context).then((value) {
      if (value.status == RequestStatus.successRequest) {
        emit(BankDataLoaded(value.data));
      } else {
        emit(FetchFailed());
      }
    });
  }
}
