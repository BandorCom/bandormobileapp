import 'package:bandar_motor/app/home/viewmodel/beranda_vm.dart';
import 'package:bandar_motor/app/product/cubits/product_cubit.dart';
import 'package:bandar_motor/app/product/cubits/sparepart_cubit.dart';
import 'package:bandar_motor/shared/cubits/const/const_helper.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class MyProductVM extends BaseViewModel {
  ProductCubit productCubit = ProductCubit();
  SparepartCubit sparepartCubit = SparepartCubit();
  CategoryTypeEnum selectedCategory = CategoryTypeEnum.bike;

  onChangeCategory(BuildContext context, CategoryTypeEnum value) {
    if (value != selectedCategory) {
      if (value == CategoryTypeEnum.bike) {
        productCubit.onLoadMyProduct(context);
      } else if (value == CategoryTypeEnum.apparel) {
        sparepartCubit.onLoadMySparepart(context,
            categoryId: ConstHelper.apparelId);
      } else {
        sparepartCubit.onLoadMySparepart(context,
            categoryId: ConstHelper.sparepartId);
      }
    }

    selectedCategory = value;
    notifyListeners();
  }

  List<String> getCategoryTitle(BuildContext context) {
    return [
      Languages.of(context).bikeCategory,
      Languages.of(context).sparepartCategory,
      Languages.of(context).apparel,
    ];
  }

  List<CategoryTypeEnum> getCategoryType() {
    return [
      CategoryTypeEnum.bike,
      CategoryTypeEnum.sparepart,
      CategoryTypeEnum.apparel
    ];
  }
}
