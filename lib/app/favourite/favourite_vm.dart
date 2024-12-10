import 'package:bandar_motor/app/home/viewmodel/beranda_vm.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/api/services/fetch_service.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/functions/yes_or_no_dialog.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:stacked/stacked.dart';

class FavouriteVM extends BaseViewModel {
  FetchCubit likesCubit = FetchCubit();

  CategoryTypeEnum selectedCategory = CategoryTypeEnum.bike;

  deleteFavourite(
    BuildContext context,
    String id,
  ) async {
    yesOrNoDialog(context,
            title: 'Hapus Dari Daftar Favourite',
            desc:
                'Apakah Anda yakin untuk menghapus data produk dari favourite?')
        .then((value) {
      if (value) {
        if (selectedCategory != CategoryTypeEnum.bike) {
          EasyLoading.show();

          FetchService.changeStatusLikeSparepart(context, id: id)
              .then((valueAPI) {
            EasyLoading.dismiss();
            if (valueAPI.status == RequestStatus.successRequest) {
              likesCubit.onLoadMyLikes(context, type: selectedCategory);
            } else {
              showSnackbar(context,
                  title: 'Hapus Favorit',
                  message: 'Gagal menghapus favorit silahkan coba lagi',
                  customColor: Colors.orange);
            }
          });
        } else {
          EasyLoading.show();

          FetchService.changeStatusLikeProduct(context, id: id)
              .then((valueAPI) {
            EasyLoading.dismiss();
            if (valueAPI.status == RequestStatus.successRequest) {
              likesCubit.onLoadMyLikes(context, type: selectedCategory);
            } else {
              showSnackbar(context,
                  title: 'Hapus Favorit',
                  message: 'Gagal menghapus favorit silahkan coba lagi',
                  customColor: Colors.orange);
            }
          });
        }
      }
    });
  }

  onChangeCategory(BuildContext context, CategoryTypeEnum value) {
    if (value != selectedCategory) {
      likesCubit.onLoadMyLikes(context, type: value);
    }

    selectedCategory = value;
    notifyListeners();
  }

  onInit(BuildContext context) {
    likesCubit.onLoadMyLikes(context, type: CategoryTypeEnum.bike);
  }

  List<String> getCategoryTitle(BuildContext context) {
    return [
      Languages.of(context).bikeCategory,
      'Sparepart & Apparel',
    ];
  }

  List<CategoryTypeEnum> getCategoryType() {
    return [
      CategoryTypeEnum.bike,
      CategoryTypeEnum.sparepart,
    ];
  }
}
