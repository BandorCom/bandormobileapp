import 'package:bandar_motor/app/product/cubits/product_cubit.dart';
import 'package:bandar_motor/app/product/product_service.dart';
import 'package:bandar_motor/app/product/widgets/product_color_picker_widget.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/cubits/const/const_helper.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/functions/currency_formater.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/models/color_model.dart';
import 'package:bandar_motor/shared/models/merk_model.dart';
import 'package:bandar_motor/shared/models/product_model.dart';
import 'package:bandar_motor/shared/models/type_model.dart';
import 'package:bandar_motor/shared/widgets/search_bottomsheet.dart';
import 'package:bandar_motor/shared/widgets/year_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:stacked/stacked.dart';

class MyProductFormVM extends BaseViewModel {
  ProductCubit subCategoryCubit = ProductCubit();
  FetchCubit merkCubit = FetchCubit();
  FetchCubit typeCubit = FetchCubit();

  FetchCubit colorCubit = FetchCubit();

  ProductSubCategory? selectedSubcategory;
  MerkModel? selectedMerk;
  TypeModel? selectedType;
  String? subcategoryValidation;
  String? merkValidation;
  String? typeValidation;

  int? selectedYear;
  bool isNew = true;
  TextEditingController odometerController = TextEditingController();
  ColorModel? selectedColor;
  TextEditingController priceController = TextEditingController();
  TextEditingController descController = TextEditingController();

  String? yearValidation;
  String? odometerValidation;
  String? colorValidation;
  String? priceValidation;
  String? descValidation;

  onChangeNew(bool value) {
    isNew = value;
    notifyListeners();
  }

  onYearPick(BuildContext context) async {
    int? result = await showYearPicker(context, title: 'Tahun Produk');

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
    if (value.isEmpty) {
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
          return ProductColorPickerWidget(data: data, title: 'Pilih Warna');
        });

    if (result != null) {
      selectedColor = result;
      colorValidation = null;
      notifyListeners();
    }
  }

  onColorValidation(BuildContext context) {
    if (selectedColor == null) {
      colorValidation =
          Languages.of(context).requiredField(Languages.of(context).color);
    } else {
      colorValidation = null;
    }
    notifyListeners();
  }

  onOdometerValidation(BuildContext context, String value) {
    if (value.isEmpty) {
      odometerValidation =
          Languages.of(context).requiredField(Languages.of(context).odometer);
    } else {
      odometerValidation = null;
    }
    notifyListeners();
  }

  onYearValidation(BuildContext context) {
    if (selectedYear == null) {
      yearValidation =
          Languages.of(context).requiredField(Languages.of(context).year);
    } else {
      yearValidation = null;
    }
    notifyListeners();
  }

  onInitData(BuildContext context, ProductModel data) {
    subCategoryCubit.onLoadProductSubcategory(context,
        onDataReady: (subCategoryData) {
      for (var i = 0; i < subCategoryData.length; i++) {
        if (subCategoryData[i].slug == data.subCategory.slug) {
          selectedSubcategory = subCategoryData[i];
          notifyListeners();
        }
      }
    });

    merkCubit.onLoadMerk(context, onDataReady: (merkData) {
      for (var i = 0; i < merkData.length; i++) {
        if (merkData[i].slug == data.merk.slug) {
          selectedMerk = merkData[i];
          notifyListeners();
        }
      }
    });

    typeCubit.onLoadTypeModel(context, onDataReady: (dataType) {
      for (var i = 0; i < dataType.length; i++) {
        if (dataType[i].slug == data.type.slug) {
          selectedType = dataType[i];
          notifyListeners();
        }
      }
    });

    selectedYear = int.parse(data.year);
    isNew = !(data.condition == 'bekas');
    odometerController.text = moneyChanger(data.odometer, customLabel: '');
    priceController.text = moneyChanger(data.price, customLabel: '');
    descController.text = data.desc;
    notifyListeners();

    colorCubit.onLoadColor(context, onDataReady: (dataColor) {
      for (var i = 0; i < dataColor.length; i++) {
        if (dataColor[i].name == data.color) {
          selectedColor = dataColor[i];
          notifyListeners();
        }
      }
    });
  }

  onSubCategoryPick(BuildContext context, List<ProductSubCategory> data) async {
    int? result = await modalBottomSheetWithSearch(
      context,
      data: List.generate(data.length, (index) {
        return data[index].name;
      }),
      title: 'Kategori',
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
    int? result = await modalBottomSheetWithSearch(
      context,
      data: List.generate(data.length, (index) {
        return data[index].name;
      }),
      title: 'Merk',
    );

    if (result != null) {
      selectedMerk = data[result];
      merkValidation = null;
      notifyListeners();
    }
  }

  onTypePick(BuildContext context, List<TypeModel> data) async {
    int? result = await modalBottomSheetWithSearch(
      context,
      data: List.generate(data.length, (index) {
        return data[index].name;
      }),
      title: 'Merk',
    );

    if (result != null) {
      selectedType = data[result];
      typeValidation = null;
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

  onTypeValidation(BuildContext context) {
    if (selectedType == null) {
      typeValidation = Languages.of(context)
          .requiredField(Languages.of(context).productType);
    } else {
      typeValidation = null;
    }
    notifyListeners();
  }

  onSubmit(
    BuildContext context, {
    required String id,
  }) {
    onSubcategoryValidation(
      context,
    );
    onMerkValidation(
      context,
    );
    onTypeValidation(
      context,
    );
    onYearValidation(
      context,
    );
    onOdometerValidation(context, odometerController.text);
    onColorValidation(
      context,
    );
    onPriceValidation(context, priceController.text);
    onDescValidation(context, descController.text);

    if (subcategoryValidation == null &&
        merkValidation == null &&
        typeValidation == null &&
        yearValidation == null &&
        odometerValidation == null &&
        colorValidation == null &&
        priceValidation == null &&
        descValidation == null) {
      EasyLoading.show();
      ProductService.updateProduct(
        context,
        id: id,
        categoryId: ConstHelper.productId,
        subCategoryId: selectedSubcategory!.id,
        merkId: selectedMerk!.id,
        typeId: selectedType!.id,
        colorId: selectedColor!.id,
        desc: descController.text,
        price: priceController.text.replaceAll('.', ''),
        condition: isNew ? 'baru' : 'bekas',
        tahun: selectedYear.toString(),
        odometer: odometerController.text.replaceAll('.', ''),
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
