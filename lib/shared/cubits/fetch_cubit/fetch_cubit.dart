import 'package:bandar_motor/app/cart/cart_service.dart';
import 'package:bandar_motor/app/home/viewmodel/beranda_vm.dart';
import 'package:bandar_motor/app/profile/services/address_service.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/api/services/fetch_service.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/models/color_model.dart';
import 'package:bandar_motor/shared/models/favourite_model.dart';
import 'package:bandar_motor/shared/models/menu_category_model.dart';
import 'package:bandar_motor/shared/models/merk_model.dart';
import 'package:bandar_motor/shared/models/type_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FetchCubit extends Cubit<FetchState> {
  FetchCubit() : super(FetchInitial());

  onLoadDataRates(BuildContext context, Map<String, dynamic> dataBody) {
    emit(FetchLoading());
    CartService.fetchRates(context, dataBody).then((value) {
      if (value.status == RequestStatus.successRequest) {
        emit(CourierDataLoaded(value.data));
      } else {
        emit(FetchFailed());
      }
    });
  }

  onLoadVillage(BuildContext context, String code) {
    emit(FetchLoading());
    FetchService.fetchVillage(context, code).then((value) {
      if (value.status == RequestStatus.successRequest) {
        emit(VillageLoaded(value.data));
      } else {
        emit(FetchFailed());
      }
    });
  }

  onLoadDistrict(BuildContext context, String code) {
    emit(FetchLoading());
    FetchService.fetchDistrict(context, code).then((value) {
      if (value.status == RequestStatus.successRequest) {
        emit(DistrictLoaded(value.data));
      } else {
        emit(FetchFailed());
      }
    });
  }

  onLoadCity(BuildContext context, String code,
      {Function(Map<String, dynamic>)? onDataReady}) {
    emit(FetchLoading());
    FetchService.fetchCity(context, code).then((value) {
      if (value.status == RequestStatus.successRequest) {
        if (onDataReady != null) {
          onDataReady(value.data);
        }
        emit(CityLoaded(value.data));
      } else {
        emit(FetchFailed());
      }
    });
  }

  onLoadProvince(BuildContext context,
      {Function(Map<String, dynamic>)? onDataReady}) {
    emit(FetchLoading());
    FetchService.fetchProvince(context).then((value) {
      if (value.status == RequestStatus.successRequest) {
        if (onDataReady != null) {
          onDataReady(value.data);
        }
        emit(ProvinceLoaded(value.data));
      } else {
        emit(FetchFailed());
      }
    });
  }

  onLoadMerk(BuildContext context, {Function(List<MerkModel>)? onDataReady}) {
    emit(FetchLoading());
    FetchService.fetchMerk(context).then((value) {
      if (value.status == RequestStatus.successRequest) {
        if (onDataReady != null) {
          onDataReady(value.data);
        }
        emit(MerkLoaded(value.data));
      } else {
        emit(FetchFailed());
      }
    });
  }

  onLoadTypeModel(BuildContext context,
      {Function(List<TypeModel>)? onDataReady}) {
    emit(FetchLoading());
    FetchService.fetchTypeModel(context).then((value) {
      if (value.status == RequestStatus.successRequest) {
        if (onDataReady != null) {
          onDataReady(value.data);
        }
        emit(TypeModelLoaded(value.data));
      } else {
        emit(FetchFailed());
      }
    });
  }

  onLoadColor(BuildContext context, {Function(List<ColorModel>)? onDataReady}) {
    emit(FetchLoading());
    FetchService.fetchColor(context).then((value) {
      if (value.status == RequestStatus.successRequest) {
        if (onDataReady != null) {
          onDataReady(value.data);
        }
        emit(ColorLoaded(value.data));
      } else {
        emit(FetchFailed());
      }
    });
  }

  onLoadLikeProduct(BuildContext context, String id,
      {bool isSparepart = false}) {
    emit(FetchLoading());
    FetchService.fetchStatusLikeProduct(context,
            id: id, isSparepart: isSparepart)
        .then((value) {
      if (value.status == RequestStatus.successRequest) {
        emit(LikeStatusProductLoaded(value.data));
      } else {
        emit(FetchFailed());
      }
    });
  }

  onLoadMyLikes(BuildContext context,
      {FavouritePaginationModel? currentData,
      required CategoryTypeEnum type,
      Function(bool)? onLoadingCallback}) {
    if (currentData == null) {
      emit(FetchLoading());
      FetchService.fetchMyLikes(context, page: '1', type: type).then((value) {
        if (value.status == RequestStatus.successRequest) {
          emit(FavouriteListLoaded(value.data));
        } else {
          emit(FetchFailed());
        }
      });
    } else {
      if (currentData.page < currentData.finalPage) {
        if (onLoadingCallback != null) {
          onLoadingCallback(true);
        }
        FetchService.fetchMyLikes(context,
                type: type, page: (currentData.page + 1).toString())
            .then((value) {
          if (onLoadingCallback != null) {
            onLoadingCallback(false);
          }

          if (value.status == RequestStatus.successRequest) {
            FavouritePaginationModel dataFinal = value.data;
            List<FavouriteModel> dataProduct = currentData.data;
            dataProduct.addAll(value.data);
            dataFinal.data = dataProduct;

            emit(FetchLoading());
            emit(FavouriteListLoaded(dataFinal));
          }
        });
      }
    }
  }

  onLoadMenuCategory(BuildContext context,
      {required Function(List<MenuCategory>) onDataReady}) {
    emit(FetchLoading());
    FetchService.fetchCategory(
      context,
    ).then((value) {
      if (value.status == RequestStatus.successRequest) {
        onDataReady(value.data);
        emit(MenuCategoryLoaded(value.data));
      } else {
        emit(FetchFailed());
      }
    });
  }

  onSearchAddress(BuildContext context, {required String search}) {
    emit(FetchLoading());
    AddressService.searchAddress(context, query: search).then((value) {
      if (value.status == RequestStatus.successRequest) {
        emit(AddressSearchLoaded(value.data));
      } else {
        emit(FetchFailed());
      }
    });
  }
}
