import 'package:bandar_motor/app/profile/services/bank_service.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/bank_cubit.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/models/bank_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:stacked/stacked.dart';

class BankFormVM extends BaseViewModel {
  TextEditingController bankNameController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController numberController = TextEditingController();

  String? bankNameValidation;
  String? nameValidation;
  String? numberValidation;

  onInit(BankModel? data) {
    if (data != null) {
      bankNameController.text = data.bankName;
      nameController.text = data.name;
      numberController.text = data.accountNumber;
      notifyListeners();
    }
  }

  onChangeBankName(String value) {
    if (value.isEmpty) {
      bankNameValidation = 'Mohon mengisi nama bank';
    } else {
      bankNameValidation = null;
    }
    notifyListeners();
  }

  onChangeName(String value) {
    if (value.isEmpty) {
      nameValidation = 'Mohon mengisi nama pemilik rekening';
    } else {
      nameValidation = null;
    }
    notifyListeners();
  }

  onChangeAccountNumber(String value) {
    if (value.isEmpty) {
      numberValidation = 'Mohon mengisi nomor rekening Anda';
    } else {
      numberValidation = null;
    }
    notifyListeners();
  }

  onSubmit(BuildContext context, {BankModel? data}) {
    onChangeBankName(bankNameController.text);
    onChangeName(nameController.text);
    onChangeAccountNumber(numberController.text);

    if (nameValidation == null &&
        bankNameValidation == null &&
        numberValidation == null) {
      EasyLoading.show();
      BankService.saveBankData(context,
              accountNumber: numberController.text,
              bankName: bankNameController.text,
              id: data?.id,
              name: nameController.text)
          .then((value) {
        EasyLoading.dismiss();
        if (value.status == RequestStatus.successRequest) {
          BlocProvider.of<BankCubit>(context).onLoadDataBank(context);
          Navigator.pop(context);
          showSnackbar(context,
              title: 'Data Rekening Bank',
              message: 'Berhasil menyimpan data rekening bank',
              customColor: Colors.green);
        } else {
          showSnackbar(context,
              title: 'Data Rekening Bank',
              message: value.data ?? 'Gagal menyimpan data, silahkan coba lagi',
              customColor: Colors.orange);
        }
      });
    } else {
      showSnackbar(context,
          title: 'Data Rekening Bank',
          message: 'Mohon cek kembali isian Anda',
          customColor: Colors.orange);
    }
  }
}
