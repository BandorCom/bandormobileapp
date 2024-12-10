import 'dart:io';

import 'package:bandar_motor/app/chats/chat_list_page.dart';
import 'package:bandar_motor/app/favourite/favourite_page.dart';
import 'package:bandar_motor/app/home/pages/beranda/beranda_page.dart';
import 'package:bandar_motor/app/home/viewmodel/beranda_vm.dart';
import 'package:bandar_motor/app/profile/profile_page.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/balance_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/order_count_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/seller_order_cubit.dart';
import 'package:bandar_motor/shared/functions/login_required.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class HomeVM extends BaseViewModel {
  int selectedIndex = 0;
  DateTime? currentBackPressTime;
  CategoryTypeEnum selectedCategory = CategoryTypeEnum.bike;

  onChangeCategoryBeranda(CategoryTypeEnum data) {
    selectedCategory = data;
    notifyListeners();
  }

  onBackButton(BuildContext context) {
    if (selectedIndex != 0) {
      selectedIndex = 0;
      notifyListeners();
    } else {
      DateTime now = DateTime.now();
      if (currentBackPressTime == null ||
          now.difference(currentBackPressTime!) > const Duration(seconds: 2)) {
        currentBackPressTime = now;
        showSnackbar(context,
            title: 'Keluar',
            message: 'Mohon tekan sekali lagi untuk keluar',
            customColor: Theme.of(context).primaryColor);
        return Future.value(false);
      } else {
        if (Platform.isAndroid) {
          SystemNavigator.pop();
        } else {
          exit(0);
        }
      }
    }
  }

  onChangeIndex(BuildContext context, int value) {
    if (value != 0) {
      loginRequired(context, onLoggedIn: () {
        if (value == 3) {
          // BlocProvider.of<OrderCubit>(context).onLoadDataOrder(context);
          BlocProvider.of<BalanceCubit>(context).onLoadDataBalance(context);
          BlocProvider.of<OrderCountCubit>(context).onLoadCount(context);
          BlocProvider.of<SellerOrderCubit>(context).onLoadDataOrder(context);
        }

        selectedIndex = value;
        notifyListeners();
      });
    } else {
      selectedIndex = value;
      selectedCategory = CategoryTypeEnum.bike;
      notifyListeners();
    }
  }

  Widget getScreenWidget(BuildContext context, HomeVM model) {
    if (selectedIndex == 0) {
      return BerandaPage(
        modelHome: model,
      );
    } else if (selectedIndex == 1) {
      return const FavouritePage();
    } else if (selectedIndex == 2) {
      return const ChatListPage();
    } else if (selectedIndex == 3) {
      return ProfilePage(
        onLogout: () {
          onChangeIndex(context, 0);
          showSnackbar(context,
              title: 'Keluar',
              message: 'Berhasil keluar dari akun',
              customColor: Colors.green);
        },
      );
    }

    return Container();
  }
}
