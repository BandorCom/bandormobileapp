import 'package:bandar_motor/app/cart/cart_service.dart';
import 'package:bandar_motor/app/cart/cubits/cart_cubit.dart';
import 'package:bandar_motor/app/cart/order_confirmation_page.dart';
import 'package:bandar_motor/app/chats/chat_detail_page.dart';
import 'package:bandar_motor/app/chats/chat_service.dart';
import 'package:bandar_motor/app/product/cubits/sparepart_cubit.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/api/services/fetch_service.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/functions/login_required.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/models/cart_model.dart';
import 'package:bandar_motor/shared/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:stacked/stacked.dart';

class SparepartDetailVM extends BaseViewModel {
  int selectedImage = 0;
  bool onRequestLikes = false;

  SparepartCubit sparepartCubit = SparepartCubit();
  FetchCubit statusLikeCubit = FetchCubit();

  FetchCubit cityCubit = FetchCubit();
  FetchCubit districtCubit = FetchCubit();

  onInitData(BuildContext context, {required String slug}) {
    sparepartCubit.onLoadDetailSparepart(context, id: slug,
        onDataReady: (data) {
      cityCubit.onLoadCity(context, data.seller.provinceCode ?? '');
      districtCubit.onLoadDistrict(context, data.seller.cityCode ?? '');
    });
  }

  onDirectBuy(BuildContext context, String id) {
    EasyLoading.show();
    CartService.listCart(context).then((value) {
      EasyLoading.dismiss();
      List<CartGroupingModel> data = value.data;
      CartModel? cartData;

      for (var i = 0; i < data.length; i++) {
        for (var j = 0; j < data[i].data.length; j++) {
          if (data[i].data[j].data.id == id) {
            cartData = data[i].data[j];
          }
        }
      }

      if (cartData == null) {
        if (context.mounted) {
          EasyLoading.show();
          CartService.addToCart(context, id: id, qty: '1').then((valueAdd) {
            EasyLoading.dismiss();
            if (valueAdd.status == RequestStatus.successRequest) {
              if (context.mounted) {
                BlocProvider.of<CartCubit>(context).onLoadCart(context);
                onDirectBuy(context, id);
              }
            } else {
              if (context.mounted) {
                showSnackbar(context,
                    title: Languages.of(context).addToCart,
                    message: 'Gagal menyimpan data, silahkan coba lagi nanti',
                    customColor: Colors.orange);
              }
            }
          });
        }
      } else {
        if (context.mounted) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => OrderConfirmationPage(
                        data: [
                          CartGroupingModel(
                              data: [cartData!], user: cartData.data.seller)
                        ],
                      )));
        }
      }
    });
  }

  onAddToCart(
    BuildContext context,
    String id,
  ) {
    int? qtyData;
    String? idCart;
    EasyLoading.show();
    CartService.listCart(context).then((value) {
      EasyLoading.dismiss();
      if (value.status == RequestStatus.successRequest) {
        List<CartGroupingModel> data = value.data;

        for (var i = 0; i < data.length; i++) {
          for (var j = 0; j < data[i].data.length; j++) {
            if (data[i].data[j].data.id == id) {
              qtyData = data[i].data[j].qty;
              idCart = data[i].data[j].id;
            }
          }
        }

        if (qtyData == null) {
          EasyLoading.show();
          CartService.addToCart(context, id: id, qty: '1').then((value) {
            EasyLoading.dismiss();
            if (value.status == RequestStatus.successRequest) {
              BlocProvider.of<CartCubit>(context).onLoadCart(context);
              showSnackbar(context,
                  title: Languages.of(context).addToCart,
                  message: 'Berhasil menambahkan produk ke Keranjang',
                  customColor: Colors.green);
            } else {
              showSnackbar(context,
                  title: Languages.of(context).addToCart,
                  message:
                      'Gagal menyimpan produk ke Keranjang, silahkan coba lagi',
                  customColor: Colors.orange);
            }
          });
        } else {
          EasyLoading.show();
          CartService.updateCart(context,
                  id: idCart!, qty: (qtyData! + 1).toString())
              .then((value) {
            EasyLoading.dismiss();
            if (value.status == RequestStatus.successRequest) {
              BlocProvider.of<CartCubit>(context).onLoadCart(context);
              showSnackbar(context,
                  title: Languages.of(context).addToCart,
                  message: 'Berhasil menambahkan produk ke keranjang',
                  customColor: Colors.green);
            } else {
              showSnackbar(context,
                  title: Languages.of(context).addToCart,
                  message:
                      'Gagal menyimpan produk ke keranjang, silahkan coba lagi',
                  customColor: Colors.orange);
            }
          });
        }
      } else {
        showSnackbar(context,
            title: Languages.of(context).addToCart,
            message: 'Gagal menyimpan produk ke keranjang, silahkan coba lagi',
            customColor: Colors.orange);
      }
    });
  }

  onChangeSelectedImage(int value) {
    selectedImage = 0;
    notifyListeners();
  }

  onLoadLikeStatus(BuildContext context, String id) {
    statusLikeCubit.onLoadLikeProduct(context, id, isSparepart: true);
  }

  onChangeStatusLike(BuildContext context, String id) {
    if (!onRequestLikes) {
      onRequestLikes = true;
      notifyListeners();

      FetchService.changeStatusLikeSparepart(context, id: id).then((value) {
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
                        isFromProduct: false,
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
}
