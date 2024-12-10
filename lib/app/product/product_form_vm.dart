import 'dart:io';

import 'package:bandar_motor/app/product/cubits/product_cubit.dart';
import 'package:bandar_motor/app/product/cubits/product_state.dart';
import 'package:bandar_motor/app/product/product_form/product_form_category_section.dart';
import 'package:bandar_motor/app/product/product_form/product_form_detail_section.dart';
import 'package:bandar_motor/app/product/product_form/product_form_identity_section.dart';
import 'package:bandar_motor/app/product/product_form/product_form_photo_section.dart';
import 'package:bandar_motor/app/product/product_service.dart';
import 'package:bandar_motor/app/product/sparepart_service.dart';
import 'package:bandar_motor/app/product/widgets/product_color_picker_widget.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/cubits/const/const_helper.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/functions/currency_formater.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/models/color_model.dart';
import 'package:bandar_motor/shared/models/merk_model.dart';
import 'package:bandar_motor/shared/models/product_model.dart';
import 'package:bandar_motor/shared/models/type_model.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/photo_source_picker_widget.dart';
import 'package:bandar_motor/shared/widgets/search_bottomsheet.dart';
import 'package:bandar_motor/shared/widgets/year_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:image_picker/image_picker.dart';
import 'package:stacked/stacked.dart';

class ProductFormVM extends BaseViewModel {
  FetchCubit categoryCubit = FetchCubit();

  ProductCubit subCategoryCubit = ProductCubit();
  FetchCubit merkCubit = FetchCubit();
  FetchCubit typeCubit = FetchCubit();

  FetchCubit colorCubit = FetchCubit();

  int pageIndex = 0;
  String? selectedIdCategory;
  String? selectedNameCategory;
  List<File> selectedImage = [];

  ProductSubCategory? selectedSubcategory;
  MerkModel? selectedMerk;
  TypeModel? selectedType;
  String? subcategoryValidation;
  String? merkValidation;

  int? selectedYear;
  bool isNew = true;
  TextEditingController odometerController = TextEditingController();
  ColorModel? selectedColor;
  TextEditingController priceController = TextEditingController();
  TextEditingController descController = TextEditingController();

  bool isAgree = false;

  String? yearValidation;
  String? odometerValidation;
  String? priceValidation;
  String? descValidation;
  String? agreeValidation;

  TextEditingController nameController = TextEditingController();
  String? nameValidation;

  onNameValidation(BuildContext context, String value) {
    if (value.isEmpty) {
      nameValidation =
          Languages.of(context).requiredField(Languages.of(context).title);
    } else {
      nameValidation = null;
    }
    notifyListeners();
  }

  onYearPick(BuildContext context) async {
    int? result =
        await showYearPicker(context, title: Languages.of(context).year);

    if (result != null) {
      selectedYear = result;
      yearValidation = null;
      notifyListeners();
    }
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

  onPriceValidation(BuildContext context, String value) {
    String finalValue = value;

    if (value.isNotEmpty) {
      if (double.parse(value.replaceAll('.', '')) > 10000000000) {
        finalValue = moneyChanger(10000000000, customLabel: '');
        priceController.text = moneyChanger(10000000000, customLabel: '');
      }
    }

    if (finalValue.isEmpty) {
      priceValidation =
          Languages.of(context).requiredField(Languages.of(context).price);
    } else {
      priceValidation = null;
    }
    notifyListeners();
  }

  onPickColor(BuildContext context, List<ColorModel> data) async {
    ColorModel? result = await showModalBottomSheet(
        context: context,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.85,
            minHeight: MediaQuery.of(context).size.height * 0.85),
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) {
          return ProductColorPickerWidget(
              data: data, title: Languages.of(context).color);
        });

    if (result != null) {
      selectedColor = result;
      notifyListeners();
    }
  }

  // onColorValidation(BuildContext context) {
  //   if (selectedColor == null) {
  //     colorValidation =
  //         Languages.of(context).requiredField(Languages.of(context).color);
  //   } else {
  //     colorValidation = null;
  //   }
  //   notifyListeners();
  // }

  onOdometerValidation(BuildContext context, String value) {
    if (value.isEmpty) {
      odometerValidation =
          Languages.of(context).requiredField(Languages.of(context).odometer);
    } else {
      odometerValidation = null;
    }
    notifyListeners();
  }

  onYearValidation(
    BuildContext context,
  ) {
    if (selectedYear == null) {
      yearValidation =
          Languages.of(context).requiredField(Languages.of(context).year);
    } else {
      yearValidation = null;
    }
    notifyListeners();
  }

  onAggreeValidation(BuildContext context) {
    if (isAgree) {
      agreeValidation = null;
    } else {
      agreeValidation = Languages.of(context).pleaseAgreePrivacyPolicy;
    }
    notifyListeners();
  }

  onChangeAgree(bool value) {
    isAgree = value;
    if (isAgree) {
      agreeValidation = null;
    }
    notifyListeners();
  }

  onChangeNew(bool value) {
    isNew = value;
    notifyListeners();
  }

  onSubCategoryPick(BuildContext context, List<ProductSubCategory> data) async {
    int? result = await modalBottomSheetWithSearch(
      context,
      data: List.generate(data.length, (index) {
        return data[index].name;
      }),
      title: Languages.of(context).category,
    );

    if (result != null) {
      selectedSubcategory = data[result];
      subcategoryValidation = null;
      notifyListeners();
    }
  }

  onSubcategoryValidation(BuildContext context) {
    if (selectedSubcategory == null) {
      subcategoryValidation =
          Languages.of(context).requiredField(Languages.of(context).category);
    } else {
      subcategoryValidation = null;
    }
    notifyListeners();
  }

  onMerkPick(BuildContext context, List<MerkModel> data) async {
    List<MerkModel> dataFinal = data;
    MerkModel? dataTemp;

    for (var i = 0; i < dataFinal.length; i++) {
      if (dataFinal[i].name.toLowerCase() == 'lain-lain') {
        dataTemp = dataFinal[i];
        dataFinal.removeAt(i);
      }
    }

    if (dataTemp != null) {
      dataFinal.add(dataTemp);
    }

    int? result = await modalBottomSheetWithSearch(
      context,
      data: List.generate(data.length, (index) {
        return data[index].name;
      }),
      title: Languages.of(context).merk,
    );

    if (result != null) {
      selectedMerk = data[result];
      merkValidation = null;
      notifyListeners();
    }
  }

  onMerkValidation(BuildContext context) {
    if (selectedMerk == null) {
      merkValidation =
          Languages.of(context).requiredField(Languages.of(context).merk);
    } else {
      merkValidation = null;
    }
    notifyListeners();
  }

  onTypePick(BuildContext context, List<TypeModel> data) async {
    if (selectedMerk == null) {
      showSnackbar(context,
          title: 'Model Produk',
          message: 'Mohon pilh merk terlebih dahulu',
          customColor: Colors.orange);
    } else {
      List<TypeModel> dataFinal = [];

      for (var i = 0; i < data.length; i++) {
        if (data[i].merkId == selectedMerk!.id) {
          dataFinal.add(data[i]);
        }
      }

      int? result = await modalBottomSheetWithSearch(
        context,
        data: List.generate(dataFinal.length, (index) {
          return dataFinal[index].name;
        }),
        title: Languages.of(context).productType,
      );

      if (result != null) {
        selectedType = dataFinal[result];

        notifyListeners();
      }
    }
  }

  onChangeIdCategory(String value, String valueName) {
    selectedIdCategory = value;
    selectedNameCategory = valueName;
    notifyListeners();
  }

  onChangePageIndex(int value) {
    pageIndex = value;
    notifyListeners();
  }

  onPickImage(BuildContext context) async {
    bool? resultPick = await showModalBottomSheet(
        context: context,
        backgroundColor: isDarkTheme(context) ? Colors.black : Colors.white,
        constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height * 0.4,
            maxHeight: MediaQuery.of(context).size.height * 0.4),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20), topRight: Radius.circular(20)),
        ),
        builder: (context) {
          return PhotoPickerSource(
            title: Languages.of(context).addPhoto,
          );
        });
    if (resultPick != null) {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
          source: resultPick ? ImageSource.camera : ImageSource.gallery);
      if (image != null) {
        selectedImage.add(File(image.path));

        notifyListeners();
      }
    }
  }

  onRemoveImage(File value) {
    selectedImage.remove(value);
    notifyListeners();
  }

  onConfirmCategory(BuildContext context) {
    if (selectedIdCategory == null) {
      showSnackbar(context,
          title: Languages.of(context).sellProduct,
          message: Languages.of(context).plesePickCategoryToContinue,
          customColor: Colors.orange);
    } else {
      onChangePageIndex(1);
    }
  }

  onConfirmPhoto(BuildContext context) {
    if (selectedImage.isEmpty) {
      showSnackbar(context,
          title: Languages.of(context).sellProduct,
          message: Languages.of(context).pleaseAdd1Picture,
          customColor: Colors.orange);
    } else {
      if (merkCubit.state is! MerkLoaded) {
        merkCubit.onLoadMerk(context);
      }

      if (subCategoryCubit is! ProductSubCategoryLoaded) {
        subCategoryCubit.onLoadProductSubcategory(context);
      }

      if (typeCubit.state is! TypeModelLoaded) {
        typeCubit.onLoadTypeModel(context);
      }

      if (selectedIdCategory == '9b285c4b-4c61-41af-b4bb-762eb893129f') {
        onChangePageIndex(2);
      } else {
        onChangePageIndex(3);
      }
    }
  }

  onConfirmIdentity(BuildContext context) {
    if (selectedIdCategory == ConstHelper.productId) {
      onSubcategoryValidation(context);
      onMerkValidation(context);

      if (subcategoryValidation == null && merkValidation == null) {
        if (colorCubit.state is! ColorLoaded) {
          colorCubit.onLoadColor(context);
        }

        onChangePageIndex(3);
      } else {
        showSnackbar(context,
            title:
                '${Languages.of(context).sell} ${selectedNameCategory ?? 'Produk'}',
            message: Languages.of(context).checkYourSubmission,
            customColor: Colors.orange);
      }
    } else {
      onChangePageIndex(3);
    }
  }

  onConfirmDetail(BuildContext context) {
    if (selectedIdCategory == ConstHelper.productId) {
      onYearValidation(context);
      onOdometerValidation(context, odometerController.text);
      onPriceValidation(context, priceController.text);
      onDescValidation(context, descController.text);
      onAggreeValidation(context);

      if (yearValidation == null &&
          odometerValidation == null &&
          priceValidation == null &&
          descValidation == null &&
          agreeValidation == null) {
        EasyLoading.show();
        ProductService.postProduct(context,
                categoryId: selectedIdCategory!,
                subCategoryId: selectedSubcategory!.id,
                merkId: selectedMerk!.id,
                typeId: selectedType!.id,
                colorId: selectedColor?.id,
                desc: descController.text,
                price: priceController.text.replaceAll('.', ''),
                condition: isNew ? 'baru' : 'bekas',
                tahun: selectedYear.toString(),
                odometer: odometerController.text.replaceAll('.', ''),
                images: selectedImage)
            .then((value) {
          EasyLoading.dismiss();
          if (value.status == RequestStatus.successRequest) {
            Navigator.pop(context);
            showSnackbar(context,
                title: Languages.of(context).sellProduct,
                message: Languages.of(context).successSaveData,
                customColor: Colors.green);
          } else {
            showSnackbar(context,
                title: Languages.of(context).sellProduct,
                message: Languages.of(context).failedSaveData,
                customColor: Colors.orange);
          }
        });
      } else {
        showSnackbar(context,
            title: Languages.of(context).sellProduct,
            message: Languages.of(context).checkYourSubmission,
            customColor: Colors.orange);
      }
    } else {
      onNameValidation(context, nameController.text);
      onPriceValidation(context, priceController.text);
      onDescValidation(context, descController.text);
      onAggreeValidation(
        context,
      );

      if (priceValidation == null &&
          descValidation == null &&
          agreeValidation == null &&
          nameValidation == null) {
        EasyLoading.show();
        SparepartService.postSparepart(context,
                categoryId: selectedIdCategory!,
                subCategoryId: selectedSubcategory?.id,
                name: nameController.text,
                desc: descController.text,
                price: priceController.text.replaceAll('.', ''),
                condition: isNew ? 'baru' : 'bekas',
                images: selectedImage)
            .then((value) {
          EasyLoading.dismiss();
          if (value.status == RequestStatus.successRequest) {
            Navigator.pop(context);
            showSnackbar(context,
                title:
                    '${Languages.of(context).save} ${selectedNameCategory ?? 'Produk'}',
                message: Languages.of(context).successSaveData,
                customColor: Colors.green);
          } else {
            showSnackbar(context,
                title:
                    '${Languages.of(context).save} ${selectedNameCategory ?? 'Produk'}',
                message: Languages.of(context).failedSaveData,
                customColor: Colors.orange);
          }
        });
      } else {
        showSnackbar(context,
            title:
                '${Languages.of(context).sell} ${selectedNameCategory ?? 'Produk'}',
            message: Languages.of(context).checkYourSubmission,
            customColor: Colors.orange);
      }
    }
  }

  String getDescPage(BuildContext context) {
    if (pageIndex == 0) {
      return '${Languages.of(context).pleasePickCategory}${selectedNameCategory ?? 'Produk'} ${Languages.of(context).thatSell}';
    } else if (pageIndex == 1) {
      return '${Languages.of(context).pleaseAddPhoto}${selectedNameCategory ?? 'Produk'} ${Languages.of(context).thatSell}';
    } else if (pageIndex == 2) {
      return '${Languages.of(context).pleaseFillInformation}${selectedNameCategory ?? 'Produk'} ${Languages.of(context).thatSell}';
    } else if (pageIndex == 3) {
      return '${Languages.of(context).pleaseFillDetailInformation}${selectedNameCategory ?? 'Produk'} ${Languages.of(context).thatSell}';
    }

    return '';
  }

  Widget getPageWidget() {
    if (pageIndex == 0) {
      return ProductFormCategorySection(
        model: this,
      );
    } else if (pageIndex == 1) {
      return ProductFormPhotoSection(
        model: this,
      );
    } else if (pageIndex == 2) {
      return ProductFormIdentitySection(model: this);
    } else if (pageIndex == 3) {
      return ProductFormDetailSection(model: this);
    }

    return Container();
  }
}
