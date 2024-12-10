import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:flutter/material.dart';

class RegisterService {
  static Future<ApiReturnValue> register(
    BuildContext context, {
    required String email,
    required String password,
    required String name,
  }) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.post,
        url: registerUrl,
        isSessionValidation: false,
        paramBody: {
          'name': name,
          'email': email,
          'password': password,
          'password_confirmation': password,
        },
        exceptionStatusCode: [201],
        auth: false);

    return response;
  }
}
