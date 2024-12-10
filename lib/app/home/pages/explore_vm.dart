import 'package:bandar_motor/app/home/pages/explore/explore_category_section.dart';
import 'package:bandar_motor/app/home/pages/explore/explore_condition_section.dart';
import 'package:bandar_motor/app/home/pages/explore/explore_merk_section.dart';
import 'package:bandar_motor/app/product/cubits/product_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class ExploreVM extends BaseViewModel {
  FetchCubit merkCubit = FetchCubit();
  ProductCubit subCategoryCubit = ProductCubit();

  int selectedIndex = 0;

  onInit(BuildContext context) {
    merkCubit.onLoadMerk(context);
    subCategoryCubit.onLoadProductSubcategory(context);
  }

  onChangeSelectedIndex(int value) {
    selectedIndex = value;
    notifyListeners();
  }

  Widget screenWidget() {
    if (selectedIndex == 0) {
      return const ExploreConditionSection();
    } else if (selectedIndex == 1) {
      return ExploreCategorySection(
        model: this,
      );
    } else if (selectedIndex == 2) {
      return ExploreMerkSection(
        model: this,
      );
    }

    return Container();
  }
}
