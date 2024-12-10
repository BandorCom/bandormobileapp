import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/api/api_function.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/api/api_progress.dart';
import 'package:bandar_motor/shared/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class LoginService {
  static Future<ApiReturnValue> registerAsSeller(
    BuildContext context, {
    required String address,
    required String phone,
    required String private,
    String? bio,
    required String cityCode,
    required String districtCode,
    required String villageCode,
    required String provinceCode,
  }) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.post,
      url: registerAsSellerUrl,
      isSessionValidation: false,
      paramBody: {
        'address': address,
        'no_handphone': phone,
        'private': private,
        'bio': bio,
        'city_code': cityCode,
        'district_code': districtCode,
        'village_code': villageCode,
        'province_code': provinceCode,
        'terms': '1',
      },
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response, byPassStatus: true);
  }

  static Future<ApiReturnValue> updateProfile(BuildContext context,
      {required String name,
      required String email,
      String? address,
      required String phone,
      required bool isPrivate,
      required String gender,
      String? bio,
      String? dateOfBirth,
      required String provinceId,
      required String cityId,
      required String districtId,
      required String villageId,
      File? avatar}) async {
    ApiReturnValue returnValue;

    Map<String, String> bodyMap = {
      'name': name,
      'email': email,
      'no_handphone': phone,
      'private': isPrivate ? 'yes' : 'no',
      'gender': gender,
      'province_code': provinceId,
      'city_code': cityId,
      'district_code': districtId,
      'village_code': villageId,
    };

    if (address != null) {
      bodyMap['address'] = address;
    }

    if (bio != null) {
      bodyMap['bio'] = bio;
    }

    if (dateOfBirth != null) {
      bodyMap['dateofbirth'] = dateOfBirth;
    }

    if (avatar == null) {
      returnValue = await ApiReturnValue.httpRequest(
        context,
        method: RequestMethod.put,
        customHeader: {
          'Accept': 'application/json',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        url: profileUrl,
        paramBody: bodyMap,
        isSessionValidation: false,
        exceptionStatusCode: [201],
      );
    } else {
      final request = APIProgressUpload(
        'POST',
        Uri.parse('$profileUrl?_method=PUT'),
        onProgress: (bytes, totalBytes) {},
      );

      SharedPreferences prefs = await SharedPreferences.getInstance();

      request.headers['Authorization'] =
          'Bearer ${json.decode(prefs.getString('login')!)['token']}';
      request.headers['Content-Type'] = 'application/json';
      request.headers['Accept'] = 'application/json';

      request.files.add(await http.MultipartFile.fromPath(
        'avatar',
        avatar.path,
      ));

      log(request.fields.toString());

      if (context.mounted) {
        try {
          final streamSend = await request.send();
          final response = await http.Response.fromStream(streamSend);
          var data = json.decode(response.body);

          log(data.toString());
          log(response.statusCode.toString());

          if (response.statusCode != 201) {
            if (response.statusCode == 401 && context.mounted) {
              returnValue = ApiReturnValue(
                  data: data, status: RequestStatus.failedRequest);
            } else {
              returnValue = ApiReturnValue(
                  data: data, status: RequestStatus.failedRequest);
            }
          } else {
            returnValue = ApiReturnValue(
                status: RequestStatus.successRequest, data: data);
          }
        } on SocketException {
          returnValue =
              ApiReturnValue(data: null, status: RequestStatus.internetIssue);
        } catch (e) {
          log(e.toString());
          returnValue =
              ApiReturnValue(status: RequestStatus.serverError, data: null);
        }
      } else {
        returnValue =
            ApiReturnValue(status: RequestStatus.serverError, data: null);
      }
    }

    return returnValue;
  }

  static Future<ApiReturnValue> fetchProfile(
    BuildContext context,
  ) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.get,
      url: profileUrl,
      isSessionValidation: false,
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(
          data: ProfileModel.fromJson(data.data['data']),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> forgotPassword(
    BuildContext context, {
    required String email,
  }) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.post,
        url: forgotPasswordUrl,
        isSessionValidation: false,
        paramBody: {
          'email': email,
        },
        exceptionStatusCode: [201],
        auth: false);

    return parsingFromAPI(
      response,
    );
  }

  static Future<ApiReturnValue> login(
    BuildContext context, {
    required String email,
    required String password,
  }) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.post,
        url: loginUrl,
        isSessionValidation: false,
        paramBody: {
          'email': email,
          'password': password,
        },
        exceptionStatusCode: [201],
        auth: false);

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(
          data: UserModel.fromJson(data.data['data']),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> loginGoogle(BuildContext context,
      {required String accessToken}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.post,
        url: loginGoogleUrl,
        isSessionValidation: false,
        paramBody: {
          'access_token': accessToken,
        },
        exceptionStatusCode: [201],
        auth: false);

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(
          data: UserModel.fromJson(data.data['data']),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> loginFacebook(BuildContext context,
      {required String accessToken}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.post,
        url: facebookLoginUrl,
        isSessionValidation: false,
        paramBody: {
          'access_token': accessToken,
        },
        exceptionStatusCode: [201],
        auth: false);

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(
          data: UserModel.fromJson(data.data['data']),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> changePassword(
    BuildContext context, {
    required String newPassword,
    String? password,
  }) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: password == null ? RequestMethod.post : RequestMethod.put,
      url: password == null ? setupPasswordUrl : updatePasswordUrl,
      isSessionValidation: false,
      paramBody: password == null
          ? {
              'password': newPassword,
              'password_confirmation': newPassword,
            }
          : json.encode({
              'current_password': password,
              'password': newPassword,
              'password_confirmation': newPassword,
            }),
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response);
  }
}
