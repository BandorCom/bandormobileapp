import 'dart:async';

import 'package:bandar_motor/app/product/cubits/product_cubit.dart';
import 'package:bandar_motor/app/product/cubits/sparepart_cubit.dart';
import 'package:bandar_motor/app/product/product_filter_model.dart';
import 'package:bandar_motor/shared/cubits/const/const_helper.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class SearchVM extends BaseViewModel {
  TextEditingController searchController = TextEditingController();
  String currentValue = '';
  Timer? _debounce;
  ProductCubit productCubit = ProductCubit();
  SparepartCubit sparepartCubit = SparepartCubit();
  SparepartCubit apparelCubit = SparepartCubit();

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  onSearchChanged(BuildContext context, String query) {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      productCubit.onLoadProduct(context,
          filter: ProductFilterModel(search: query));
      sparepartCubit.onLoadSparepart(context,
          search: query, categoryId: ConstHelper.sparepartId);
      apparelCubit.onLoadSparepart(context,
          categoryId: ConstHelper.apparelId, search: query);

      currentValue = query;
      notifyListeners();
    });
  }
}
