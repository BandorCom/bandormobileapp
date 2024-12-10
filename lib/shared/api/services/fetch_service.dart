import 'package:bandar_motor/app/home/viewmodel/beranda_vm.dart';
import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/api/api_function.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/models/color_model.dart';
import 'package:bandar_motor/shared/models/favourite_model.dart';
import 'package:bandar_motor/shared/models/menu_category_model.dart';
import 'package:bandar_motor/shared/models/merk_model.dart';
import 'package:bandar_motor/shared/models/type_model.dart';
import 'package:flutter/material.dart';

class FetchService {
  static Future<ApiReturnValue> fetchBalance(BuildContext context) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.get,
      url: sellerBalanceUrl,
    );

    return parsingFromAPI(response, byPassStatus: true, onSuccess: (data) {
      return ApiReturnValue(
          data: double.parse(data.data['data']['total'].toString()),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> fetchVillage(
      BuildContext context, String code) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.get,
        url: '$villageUrl?code=$code',
        isSessionValidation: false,
        auth: false);

    return parsingFromAPI(response, byPassStatus: true, onSuccess: (data) {
      return ApiReturnValue(
          data: response.data, status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> fetchDistrict(
      BuildContext context, String code) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.get,
        url: '$districtUrl?code=$code',
        isSessionValidation: false,
        auth: false);

    return parsingFromAPI(response, byPassStatus: true, onSuccess: (data) {
      return ApiReturnValue(
          data: response.data, status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> fetchCity(
      BuildContext context, String code) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.get,
        url: '$cityUrl?code=$code',
        isSessionValidation: false,
        auth: false);

    return parsingFromAPI(response, byPassStatus: true, onSuccess: (data) {
      return ApiReturnValue(
          data: response.data, status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> fetchProvince(
    BuildContext context,
  ) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.get,
        url: provinceUrl,
        isSessionValidation: false,
        auth: false);

    return parsingFromAPI(response, byPassStatus: true, onSuccess: (data) {
      return ApiReturnValue(
          data: response.data['province'],
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> fetchCategory(
    BuildContext context,
  ) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.get,
        url: categoryUrl,
        isSessionValidation: false,
        auth: false);

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(
          data: List.generate(response.data['data'].length, (index) {
            return MenuCategory.fromJson(response.data['data'][index]);
          }),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> fetchMyLikes(BuildContext context,
      {String page = '1', required CategoryTypeEnum type}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.get,
        url:
            '$myLikesUrl/${type == CategoryTypeEnum.sparepart ? 'sparepart' : type == CategoryTypeEnum.apparel ? 'apparel' : 'product'}?page=$page',
        isSessionValidation: false,
        auth: true);

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(
          data: FavouritePaginationModel(
            data: List.generate(response.data['data']['data'].length, (index) {
              return FavouriteModel.fromJson(
                  response.data['data']['data'][index]);
            }),
            finalPage: response.data['data']['meta']['last_page'],
            page: response.data['data']['meta']['current_page'],
          ),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> fetchStatusLikeProduct(BuildContext context,
      {required String id, bool isSparepart = false}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.get,
        url: '$myLikesUrl/${isSparepart ? 'sparepart' : 'product'}/$id',
        isSessionValidation: false,
        auth: true);

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(
          data: response.data['data'], status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> changeStatusLikeProduct(BuildContext context,
      {required String id}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.post,
        url: '$productUrl/$id/likes',
        isSessionValidation: false,
        auth: true);

    return parsingFromAPI(response, byPassStatus: true);
  }

  static Future<ApiReturnValue> changeStatusLikeSparepart(BuildContext context,
      {required String id}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.post,
        url: '$sparepartListUrl/$id/favorite',
        isSessionValidation: false,
        auth: true);

    return parsingFromAPI(response, byPassStatus: true);
  }

  static Future<ApiReturnValue> fetchMerk(
    BuildContext context,
  ) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.get,
        url: merkUrl,
        isSessionValidation: false,
        auth: false);

    return parsingFromAPI(response, byPassStatus: true, onSuccess: (data) {
      return ApiReturnValue(
          data: MerkModel.reArrangeMerk(
              List.generate(data.data['data'].length, (index) {
            return MerkModel.fromJson(data.data['data'][index]);
          })),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> fetchTypeModel(
    BuildContext context,
  ) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.get,
        url: typeModelUrl,
        isSessionValidation: false,
        auth: false);

    return parsingFromAPI(response, byPassStatus: true, onSuccess: (data) {
      return ApiReturnValue(
          data: List.generate(data.data['data'].length, (index) {
            return TypeModel.fromJson(data.data['data'][index]);
          }),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> fetchColor(
    BuildContext context,
  ) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.get,
        url: colorUrl,
        isSessionValidation: false,
        auth: false);

    return parsingFromAPI(response, byPassStatus: true, onSuccess: (data) {
      return ApiReturnValue(
          data: List.generate(data.data.length, (index) {
            return ColorModel.fromJson(data.data[index]);
          }),
          status: RequestStatus.successRequest);
    });
  }
}
