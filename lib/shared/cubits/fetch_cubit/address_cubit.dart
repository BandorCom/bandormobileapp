import 'package:bandar_motor/app/profile/services/address_service.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddressCubit extends Cubit<FetchState> {
  AddressCubit() : super(FetchInitial());

  onLoadDataAddress(BuildContext context) {
    emit(FetchLoading());
    AddressService.listAddress(context).then((value) {
      if (value.status == RequestStatus.successRequest) {
        emit(AddressListLoaded(value.data[0], value.data[1]));
      } else {
        emit(FetchFailed());
      }
    });
  }
}
