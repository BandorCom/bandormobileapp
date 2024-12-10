import 'dart:convert';

import 'package:bandar_motor/app/profile/services/address_service.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_cubit.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_state.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/address_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/functions/yes_or_no_dialog.dart';
import 'package:bandar_motor/shared/models/address_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:stacked/stacked.dart';

class AddressListVM extends BaseViewModel {
  int selectedIndex = 0;
  bool isSeller = false;

  List<String> getCategoryTitle = ['Penerima', 'Pengiriman'];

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

  onLoadDataUser(BuildContext context) {
    AuthState state = BlocProvider.of<AuthCubit>(context).state;

    if (state is AuthLoaded) {
      isSeller = state.data.role != 'user';
      notifyListeners();
    }
  }

  onChangeSelectedIndex(int value) {
    selectedIndex = value;
    notifyListeners();
  }

  onDeleteAddress(BuildContext context, String id) {
    yesOrNoDialog(
      context,
      title: 'Hapus Alamat',
      desc: 'Apakah Anda yakin untuk menghapus data Alamat?',
    ).then((value) {
      if (value) {
        EasyLoading.show();
        AddressService.deleteAddress(context, id: id).then((valueAPI) {
          EasyLoading.dismiss();
          if (valueAPI.status == RequestStatus.successRequest) {
            BlocProvider.of<AddressCubit>(context).onLoadDataAddress(context);
            showSnackbar(context,
                title: 'Hapus Alamat',
                message: 'Berhasil menghapus alamat',
                customColor: Colors.green);
          } else {
            showSnackbar(context,
                title: 'Hapus Alamat',
                message: 'Gagal menghapus alamat, silahkan coba lagi',
                customColor: Colors.orange);
          }
        });
      }
    });
  }

  List<AddressModel> getListAddressData(AddressListLoaded state) {
    if (selectedIndex == 1) {
      return state.origin == null ? [] : [state.origin!];
    } else {
      return state.destination;
    }
  }
}
