import 'dart:async';

import 'package:bandar_motor/app/home/viewmodel/beranda_vm.dart';
import 'package:bandar_motor/app/home/widgets/product_filter_widget.dart';
import 'package:bandar_motor/app/product/cubits/product_cubit.dart';
import 'package:bandar_motor/app/product/cubits/sparepart_cubit.dart';
import 'package:bandar_motor/app/product/product_filter_model.dart';
import 'package:bandar_motor/shared/cubits/const/const_helper.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class SearchResultVM extends BaseViewModel {
  TextEditingController searchController = TextEditingController();
  String currentValue = '';
  Timer? _debounce;
  ProductCubit productCubit = ProductCubit();
  ProductFilterModel filterProduct = ProductFilterModel();
  int selectedIndex = 0;

  SparepartCubit sparepartCubit = SparepartCubit();

  onChangeIndex(BuildContext context, int value) {
    selectedIndex = value;

    onLoadDataSearch(
        context,
        value == 0
            ? CategoryTypeEnum.bike
            : value == 1
                ? CategoryTypeEnum.sparepart
                : CategoryTypeEnum.apparel);
    notifyListeners();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  onSearchChanged(BuildContext context, String query) {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      filterProduct.search = query;
      currentValue = query;
      notifyListeners();

      onLoadDataProductFilter(context);
    });
  }

  onLoadDataSearch(BuildContext context, CategoryTypeEnum type) {
    if (type == CategoryTypeEnum.bike) {
      onLoadDataProductFilter(context);
    } else {
      onLoadDataSparepartFilter(context, type: type);
    }
  }

  onLoadDataProductFilter(BuildContext context) {
    productCubit.onLoadProduct(context, filter: filterProduct);
  }

  onLoadDataSparepartFilter(BuildContext context,
      {required CategoryTypeEnum type}) {
    sparepartCubit.onLoadSparepart(context,
        categoryId: type == CategoryTypeEnum.sparepart
            ? ConstHelper.sparepartId
            : ConstHelper.apparelId,
        search: filterProduct.search ?? '');
  }

  onInitPage(BuildContext context,
      {ProductFilterModel? currentFilter, required CategoryTypeEnum type}) {
    if (currentFilter != null) {
      searchController.text = currentFilter.search ?? '';
      filterProduct = currentFilter;
    }

    if (type == CategoryTypeEnum.bike) {
      onLoadDataProductFilter(context);
      selectedIndex = 0;
    } else {
      onLoadDataSparepartFilter(context, type: type);
      if (type == CategoryTypeEnum.sparepart) {
        selectedIndex = 1;
      } else {
        selectedIndex = 2;
      }
    }

    notifyListeners();
  }

  List<String> getFilterApplied(BuildContext context) {
    List<String> finalData = [];

    if (filterProduct.priceOrderBy != null) {
      if (filterProduct.priceOrderBy == 'desc') {
        finalData.add('Urutkan dari Harga Tertinggi');
      } else {
        finalData.add('Urutkan dari Harga Terendah');
      }
    }

    if (filterProduct.subCategory != null) {
      finalData.add(
          '${filterProduct.subCategory!.split(',').length} ${Languages.of(context).subCategory}');
    }

    if (filterProduct.merk != null) {
      finalData.add(
          '${filterProduct.merk!.split(',').length} ${Languages.of(context).merk}');
    }

    if (filterProduct.condition != null) {
      finalData.add(
          '${Languages.of(context).condition} ${filterProduct.condition == 'baru' ? Languages.of(context).newLabel : Languages.of(context).usedLabel}');
    }

    if (filterProduct.maxYear != null && filterProduct.minYear != null) {
      String finalFilter = '';
      if (filterProduct.minYear != null) {
        finalFilter = '$finalFilter${filterProduct.minYear}';
      }

      if (filterProduct.minYear != null && filterProduct.maxYear != null) {
        finalFilter = '$finalFilter - ';
      }

      if (filterProduct.maxYear != null) {
        finalFilter = '$finalFilter${filterProduct.maxYear}';
      }

      finalData.add(finalFilter);
    }

    return finalData;
  }

  onTapFilter(BuildContext context) async {
    ProductFilterModel? result = await showModalBottomSheet(
        context: context,
        backgroundColor: isDarkTheme(context) ? Colors.black : Colors.white,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20), topRight: Radius.circular(20))),
        isScrollControlled: true,
        constraints:
            BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.9),
        builder: (context) {
          return ProductFilterWidget(
            currentFilter: filterProduct,
          );
        });

    if (result != null && context.mounted) {
      filterProduct.priceOrderBy = result.priceOrderBy;
      filterProduct.subCategory = result.subCategory;
      filterProduct.merk = result.merk;
      filterProduct.condition = result.condition;
      filterProduct.minYear = result.minYear;
      filterProduct.maxYear = result.maxYear;
      filterProduct.minOdometer = result.minOdometer;
      filterProduct.maxOdometer = result.maxOdometer;

      notifyListeners();
      onLoadDataProductFilter(context);
    }
  }
}
