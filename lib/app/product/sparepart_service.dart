import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:http/http.dart' as http;

import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/api/api_function.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/api/api_progress.dart';
import 'package:bandar_motor/shared/models/sparepart_model.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SparepartService {
  static Future<ApiReturnValue> fetchMySparepart(BuildContext context,
      {String page = '1', String? categoryId}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.get,
      url: '$mySparepartUrl?category_id=${categoryId ?? ''}',
      isSessionValidation: false,
    );

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(
          data: response.data['data'] == null
              ? SparepartPaginationModel(data: [], page: 1, lastPage: 1)
              : SparepartPaginationModel(
                  data: List.generate(response.data['data']['data'].length,
                      (index) {
                    return SparepartModel.fromJson(
                        response.data['data']['data'][index]);
                  }),
                  lastPage: response.data['data']['meta']['last_page'],
                  page: response.data['data']['meta']['current_page'],
                ),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> deleteImage(BuildContext context,
      {required String id}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.delete,
      url: '$sparepartListUrl/image/$id',
      isSessionValidation: false,
    );

    return parsingFromAPI(response);
  }

  static Future<ApiReturnValue> addSparepartImage(BuildContext context,
      {required String id, required File image}) async {
    final request = APIProgressUpload(
      'POST',
      Uri.parse("$sparepartListUrl/$id/add-image"),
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

  static Future<ApiReturnValue> deleteSparepart(BuildContext context,
      {required String id}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.delete,
      url: '$sparepartListUrl/$id/delete',
      isSessionValidation: false,
    );

    return parsingFromAPI(response);
  }

  static Future<ApiReturnValue> updateSparepart(BuildContext context,
      {required String subCategoryId,
      required String categoryId,
      required String desc,
      required String price,
      required String name,
      required String condition,
      required String id}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.put,
      url: '$sparepartListUrl/$id',
      paramBody: json.encode({
        'category_id': categoryId,
        'sub_category_id': subCategoryId,
        'name': name,
        'description': desc,
        'kondisi': condition,
        'price': price,
      }),
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(data: null, status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> postSparepart(BuildContext context,
      {required String categoryId,
      String? subCategoryId,
      required String desc,
      required String price,
      required String name,
      required String condition,
      required List<File> images}) async {
    final request = APIProgressUpload(
      'POST',
      Uri.parse(sparepartListUrl),
      onProgress: (bytes, totalBytes) {},
    );

    SharedPreferences prefs = await SharedPreferences.getInstance();

    request.headers['Authorization'] =
        'Bearer ${json.decode(prefs.getString('login')!)['token']}';
    request.headers['Content-Type'] = 'application/json';
    request.headers['Accept'] = 'application/json';

    request.fields['category_id'] = categoryId;
    request.fields['sub_category_id'] = subCategoryId ?? '';
    request.fields['name'] = name;
    request.fields['description'] = desc;
    request.fields['kondisi'] = condition;
    request.fields['price'] = price;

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

  static Future<ApiReturnValue> fetchSparepart(BuildContext context,
      {String page = '1', String? categoryId, String search = ''}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.get,
        url: '$sparepartListUrl?category_id=${categoryId ?? ''}&search=$search',
        isSessionValidation: false,
        exceptionStatusCode: [201],
        auth: false);

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(
          data: SparepartPaginationModel(
            data: List.generate(response.data['data']['data'].length, (index) {
              return SparepartModel.fromJson(
                  response.data['data']['data'][index]);
            }),
            lastPage: response.data['data']['meta']['last_page'],
            page: response.data['data']['meta']['current_page'],
          ),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> fetchSparepartDetail(BuildContext context,
      {required String id}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.get,
        url: '$sparepartListUrl/$id',
        isSessionValidation: false,
        exceptionStatusCode: [201],
        auth: false);

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(
          data: SparepartModel.fromJson(data.data['data']),
          status: RequestStatus.successRequest);
    });
  }
}
