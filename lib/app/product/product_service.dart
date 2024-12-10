import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:bandar_motor/app/product/product_filter_model.dart';
import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/api/api_function.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/api/api_progress.dart';
import 'package:bandar_motor/shared/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ProductService {
  static Future<ApiReturnValue> addProductImage(BuildContext context,
      {required String id, required File image}) async {
    final request = APIProgressUpload(
      'POST',
      Uri.parse("$myProductUrl/$id/add-image"),
      onProgress: (bytes, totalBytes) {},
    );

    SharedPreferences prefs = await SharedPreferences.getInstance();

    request.headers['Authorization'] =
        'Bearer ${json.decode(prefs.getString('login')!)['token']}';
    request.headers['Content-Type'] = 'application/json';
    request.headers['Accept'] = 'application/json';

    request.files.add(await http.MultipartFile.fromPath(
      'image',
      image.path,
    ));

    log(request.fields.toString());

    if (context.mounted) {
      try {
        final streamSend = await request.send();
        final response = await http.Response.fromStream(streamSend);
        var data = json.decode(response.body);

        log(data.toString());
        log(response.statusCode.toString());

        if (response.statusCode != 200) {
          if (response.statusCode == 401 && context.mounted) {
            return ApiReturnValue(
                data: data, status: RequestStatus.failedRequest);
          } else {
            return ApiReturnValue(
                data: data, status: RequestStatus.failedRequest);
          }
        } else {
          return ApiReturnValue(
              status: RequestStatus.successRequest, data: data);
        }
      } on SocketException {
        return ApiReturnValue(data: null, status: RequestStatus.internetIssue);
      } catch (e) {
        return ApiReturnValue(status: RequestStatus.serverError, data: null);
      }
    } else {
      return ApiReturnValue(status: RequestStatus.serverError, data: null);
    }
  }

  static Future<ApiReturnValue> updateProduct(BuildContext context,
      {required String subCategoryId,
      required String categoryId,
      required String merkId,
      required String typeId,
      required String colorId,
      required String desc,
      required String price,
      required String condition,
      required String tahun,
      required String odometer,
      required String id}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.put,
      url: '$myProductUrl/$id/update',
      paramBody: json.encode({
        'category_id': categoryId,
        'sub_category_id': subCategoryId,
        'merk_id': merkId,
        'type_model_id': typeId,
        'price': price,
        'tahun': tahun,
        'description': desc,
        'jarak_tempuh': odometer,
        'kondisi': condition,
      }),
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(data: null, status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> postProduct(BuildContext context,
      {required String categoryId,
      required String subCategoryId,
      required String merkId,
      String? typeId,
      String? colorId,
      required String desc,
      required String price,
      required String condition,
      required String tahun,
      required String odometer,
      required List<File> images}) async {
    final request = APIProgressUpload(
      'POST',
      Uri.parse(postProductUrl),
      onProgress: (bytes, totalBytes) {},
    );

    SharedPreferences prefs = await SharedPreferences.getInstance();

    request.headers['Authorization'] =
        'Bearer ${json.decode(prefs.getString('login')!)['token']}';
    request.headers['Content-Type'] = 'application/json';
    request.headers['Accept'] = 'application/json';

    request.fields['category_id'] = categoryId;
    request.fields['sub_category_id'] = subCategoryId;
    request.fields['merk_id'] = merkId;
    request.fields['type_model_id'] = typeId ?? '';
    request.fields['color_id'] = colorId ?? '';
    request.fields['description'] = desc;
    request.fields['price'] = price;
    request.fields['kondisi'] = condition;
    request.fields['tahun'] = tahun;
    request.fields['jarak_tempuh'] = odometer;

    for (var i = 0; i < images.length; i++) {
      request.files.add(await http.MultipartFile.fromPath(
        'images[$i]',
        images[i].path,
      ));
    }

    log(request.fields.toString());

    if (context.mounted) {
      try {
        final streamSend = await request.send();
        final response = await http.Response.fromStream(streamSend);
        var data = json.decode(response.body);

        log(data.toString());
        log(response.statusCode.toString());

        if (response.statusCode != 200) {
          if (response.statusCode == 401 && context.mounted) {
            return ApiReturnValue(
                data: data, status: RequestStatus.failedRequest);
          } else {
            return ApiReturnValue(
                data: data, status: RequestStatus.failedRequest);
          }
        } else {
          return ApiReturnValue(
              status: RequestStatus.successRequest, data: data);
        }
      } on SocketException {
        return ApiReturnValue(data: null, status: RequestStatus.internetIssue);
      } catch (e) {
        return ApiReturnValue(status: RequestStatus.serverError, data: null);
      }
    } else {
      return ApiReturnValue(status: RequestStatus.serverError, data: null);
    }
  }

  static Future<ApiReturnValue> fetchProduct(BuildContext context,
      {required ProductFilterModel filter, String page = '1'}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.get,
        url: urlParamBuilder(productListUrl, {
          'subcategory': filter.subCategory,
          'search': filter.search,
          'category': filter.category,
          'merk': filter.merk,
          'typeModel': filter.typeModel,
          'provinsi': filter.provinsi,
          'city': filter.city,
          'min_year': filter.minYear,
          'max_year': filter.maxYear,
          'condition': filter.condition,
          'min_odometer': filter.minOdometer,
          'max_odometer': filter.maxOdometer,
          'min_price': filter.minPrice,
          'max_price': filter.maxPrice,
          'price_order_by': filter.priceOrderBy
        }),
        isSessionValidation: false,
        exceptionStatusCode: [201],
        auth: false);

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(
          data: response.data['data'] == null
              ? ProductPaginationModel(data: [], page: 1, lastPage: 1)
              : ProductPaginationModel(
                  data: List.generate(response.data['data']['data'].length,
                      (index) {
                    return ProductModel.fromJson(
                        response.data['data']['data'][index]);
                  }),
                  lastPage: response.data['data']['meta']['last_page'],
                  page: response.data['data']['meta']['current_page'],
                ),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> fetchMyProduct(BuildContext context,
      {String page = '1'}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.get,
      url: myProductUrl,
      isSessionValidation: false,
    );

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(
          data: ProductPaginationModel(
            data: List.generate(response.data['data']['data'].length, (index) {
              return ProductModel.fromJson(
                  response.data['data']['data'][index]);
            }),
            lastPage: response.data['data']['meta']['last_page'],
            page: response.data['data']['meta']['current_page'],
          ),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> fetchSubCategory(
    BuildContext context,
  ) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.get,
        url: subCategoryUrl,
        isSessionValidation: false,
        auth: false);

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(
          data: ProductSubCategory.reArrangeSubCategory(
              List.generate(response.data['data'].length, (index) {
            return ProductSubCategory.fromJson(response.data['data'][index]);
          })),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> fetchProductDetail(BuildContext context,
      {required String id}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.get,
        url: '$productUrl/$id',
        isSessionValidation: false,
        auth: false);

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(
          data: ProductModel.fromJson(response.data['data']),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> deleteProduct(BuildContext context,
      {required String id}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.delete,
      url: '$myProductUrl/$id/delete',
      isSessionValidation: false,
    );

    return parsingFromAPI(response);
  }

  static Future<ApiReturnValue> deleteImage(BuildContext context,
      {required String id}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.delete,
      url: '$myProductUrl/image/$id',
      isSessionValidation: false,
    );

    return parsingFromAPI(response);
  }
}
