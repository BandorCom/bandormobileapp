import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum RequestStatus {
  successRequest,
  failedRequest,
  failedParsing,
  serverError,
  internetIssue,
  cancelRequest
}

enum RequestMethod { post, get, put, delete, formData }

class ApiReturnValue<T> {
  T data;
  RequestStatus status;

  ApiReturnValue({required this.data, required this.status});

  static Future<ApiReturnValue<dynamic>> httpRequest(
    BuildContext context, {
    required String url,
    required RequestMethod method,
    bool isSessionValidation = true,
    Object? paramBody,
    List<int>? exceptionStatusCode,
    String? customAuthField,
    bool auth = true,
    Map<String, String>? customHeader,
    bool differentTokenField = false,
    http.MultipartRequest? formRequest,
  }) async {
    ApiReturnValue<dynamic> returnValue;

    Map<String, String> headers = customHeader ??
        {
          'Content-Type': 'application/json; charset=UTF-8',
          'Accept': 'application/json',
        };

    if (auth) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      if (prefs.getString('login') != null) {
        headers['Authorization'] =
            'Bearer ${json.decode(prefs.getString('login')!)['token']}';
      }
    }

    log("${method.toString()} Request to:");
    log(url);
    log('Header : $headers');
    log('Body : $paramBody');

    log('----------------------------------------------------');

    // try {
    late Response response;

    if (method == RequestMethod.post) {
      response = await http.post(
        Uri.parse(url),
        body: json.encode(paramBody),
        headers: headers,
      );
    } else if (method == RequestMethod.get) {
      response = await http.get(
        Uri.parse(url),
        headers: headers,
      );
    } else if (method == RequestMethod.put) {
      response = await http.put(
        Uri.parse(url),
        body: paramBody,
        headers: headers,
      );
    } else if (method == RequestMethod.delete) {
      response = await http.delete(
        Uri.parse(url),
        headers: headers,
      );
    } else if (method == RequestMethod.formData) {
      final streamSend = await formRequest!.send();
      response = await http.Response.fromStream(streamSend);
    }

    var data = json.decode(response.body);
    log('Response From $url');
    log(response.statusCode.toString());
    log(data.toString());

    if (response.statusCode != 200) {
      if (exceptionStatusCode != null) {
        if (exceptionStatusCode.contains(response.statusCode)) {
          returnValue =
              ApiReturnValue(status: RequestStatus.successRequest, data: data);
        } else {
          returnValue =
              ApiReturnValue(data: data, status: RequestStatus.failedRequest);
        }
      } else {
        returnValue =
            ApiReturnValue(data: data, status: RequestStatus.failedRequest);
      }
    } else {
      returnValue =
          ApiReturnValue(status: RequestStatus.successRequest, data: data);
    }
    // } catch (e) {
    //   log('Error $e');
    //   returnValue =
    //       ApiReturnValue(status: RequestStatus.serverError, data: null);
    // }

    return returnValue;
  }
}
