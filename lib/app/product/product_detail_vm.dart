import 'package:bandar_motor/app/chats/chat_detail_page.dart';
import 'package:bandar_motor/app/chats/chat_service.dart';
import 'package:bandar_motor/app/product/cubits/product_cubit.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/api/services/fetch_service.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/functions/login_required.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class ProductDetailVM extends BaseViewModel {
  int selectedImage = 0;
  bool onRequestLikes = false;
  ProductCubit productCubit = ProductCubit();
  FetchCubit statusLikeCubit = FetchCubit();

  FetchCubit cityCubit = FetchCubit();
  FetchCubit districtCubit = FetchCubit();

  onInitData(BuildContext context, String id) {
    productCubit.onLoadDetailProduct(context, id: id, onDataReady: (data) {
      cityCubit.onLoadCity(context, data.seller.provinceCode ?? '');
      districtCubit.onLoadDistrict(context, data.seller.cityCode ?? '');
    });
  }

  onChatSeller(BuildContext context,
      {required String productId,
      required String userId,
      required String productSlug,
      required UserModel user}) {
    loginRequired(context, onLoggedIn: () {
      ChatService.createChatRoom(context, id: userId).then((value) {
        if (value.status == RequestStatus.successRequest) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => ChatDetailPage(
                        id: value.data,
                        productId: productId,
                        productSlug: productSlug,
                        user: user,
                      )));
        } else {
          showSnackbar(context,
              title: 'Chat Seller',
              message: value.data ?? 'Mohon coba kembali',
              customColor: Colors.orange);
        }
      });
    });
  }

  onChangeSelectedImage(int value) {
    selectedImage = 0;
    notifyListeners();
  }

  onLoadLikeStatus(BuildContext context, String id) {
    statusLikeCubit.onLoadLikeProduct(context, id);
  }

  onChangeStatusLike(BuildContext context, String id) {
    if (!onRequestLikes) {
      onRequestLikes = true;
      notifyListeners();

      FetchService.changeStatusLikeProduct(context, id: id).then((value) {
        onRequestLikes = false;
        notifyListeners();
        if (value.status == RequestStatus.successRequest) {
          onLoadLikeStatus(context, id);
        } else {
          showSnackbar(context,
              title: 'Favourite',
              message: 'Gagal merubah status favourite, mohon coba lagi',
              customColor: Colors.orange);
        }
      });
    }
  }
}
