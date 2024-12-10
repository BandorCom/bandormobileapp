import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'dart:async';

class AddressSearchVM extends BaseViewModel {
  FetchCubit searchCubit = FetchCubit();

  TextEditingController searchController = TextEditingController();
  Timer? debounce;
  String currentValue = '';

  onSearchChanged(BuildContext context, String query) {
    currentValue = query;
    notifyListeners();

    if (query.isNotEmpty) {
      if (debounce?.isActive ?? false) debounce?.cancel();
      debounce = Timer(const Duration(milliseconds: 500), () {
        searchCubit.onSearchAddress(context, search: query);
      });
    }
  }
}
