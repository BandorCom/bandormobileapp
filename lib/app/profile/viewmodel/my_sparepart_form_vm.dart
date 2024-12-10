import 'package:bandar_motor/app/home/viewmodel/beranda_vm.dart';
import 'package:bandar_motor/app/product/cubits/product_cubit.dart';
import 'package:bandar_motor/app/product/sparepart_service.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/cubits/const/const_helper.dart';
import 'package:bandar_motor/shared/functions/currency_formater.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/models/sparepart_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:stacked/stacked.dart';

class MySparepartFormVM extends BaseViewModel {
  ProductCubit subCategoryCubit = ProductCubit();

  bool isNew = true;
  TextEditingController nameController = TextEditingController();
  TextEditingController descController = TextEditingController();
  TextEditingController priceController = TextEditingController();

  String? nameValidation;
  String? priceValidation;
  String? descValidation;
  String? subcategoryValidation;

  onChangeNew(bool value) {
    isNew = value;
    notifyListeners();
  }

  onDescValidation(BuildContext context, String value) {
    if (value.isEmpty) {
      descValidation =
          Languages.of(context).requiredField(Languages.of(context).desc);
    } else {
      descValidation = null;
    }
    notifyListeners();
  }

  onNameValidation(BuildContext context, String value) {
    if (value.isEmpty) {
      nameValidation =
          Languages.of(context).requiredField(Languages.of(context).name);
    } else {
      nameValidation = null;
    }
    notifyListeners();
  }

  onPriceValidation(BuildContext context, String value) {
    if (value.isEmpty) {
      priceValidation =
          Languages.of(context).requiredField(Languages.of(context).price);
    } else {
      priceValidation = null;
    }
    notifyListeners();
  }

  onInitData(BuildContext context, SparepartModel data) {
    isNew = !(data.condition == 'bekas');
    nameController.text = data.name;
    priceController.text = moneyChanger(data.price, customLabel: '');
    descController.text = data.description;
    notifyListeners();
  }

  onSubmit(
    BuildContext context, {
    required String id,
    required CategoryTypeEnum type,
  }) {
    onPriceValidation(context, priceController.text);
    onDescValidation(context, descController.text);
    onNameValidation(context, descController.text);

    if (subcategoryValidation == null &&
        nameValidation == null &&
        priceValidation == null &&
        descValidation == null) {
      EasyLoading.show();
      SparepartService.updateSparepart(
        context,
        id: id,
        categoryId: type == CategoryTypeEnum.sparepart
            ? ConstHelper.sparepartId
            : ConstHelper.apparelId,
        subCategoryId: '',
        name: nameController.text,
        desc: descController.text,
        price: priceController.text.replaceAll('.', ''),
        condition: isNew ? 'baru' : 'bekas',
      ).then((value) {
        EasyLoading.dismiss();
        if (value.status == RequestStatus.successRequest) {
          Navigator.pop(context, true);

          showSnackbar(context,
              title: Languages.of(context).updateProductInformation,
              message: Languages.of(context).successSaveData,
              customColor: Colors.green);
        } else {
          showSnackbar(context,
              title: Languages.of(context).updateProductInformation,
              message: Languages.of(context).failedSaveData,
              customColor: Colors.orange);
        }
      });
    } else {
      showSnackbar(context,
          title: Languages.of(context).updateProductInformation,
          message: Languages.of(context).checkYourSubmission,
          customColor: Colors.orange);
    }
  }
}
