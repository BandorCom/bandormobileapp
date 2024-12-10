import 'dart:convert';
import 'dart:developer';

import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/api/api_function.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/models/cart_model.dart';
import 'package:bandar_motor/shared/models/courier_model.dart';
import 'package:bandar_motor/shared/models/order_count_model.dart';
import 'package:bandar_motor/shared/models/order_model.dart';
import 'package:bandar_motor/shared/models/payment_instruction_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class CartService {
  static Future<ApiReturnValue> loadOrderCount(
    BuildContext context,
  ) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.get,
      url: counterUrl,
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(
          data: OrderCountModel.fromJson(data.data['data']),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> getDetailOrder(BuildContext context,
      {required String id}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.get,
      url: '$orderUrl?order_id=$id',
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(
          data: OrderModel.fromJson(response.data['data']['data'][0]),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> getSellerDetailOrder(BuildContext context,
      {required String id}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.get,
      url: '$sellerOrderUrl?order_id=$id',
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(
          data: OrderModel.fromJson(response.data['data'][0]),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> getOrder(BuildContext context,
      {String page = '1', String status = 'pending'}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.get,
      url: '$orderUrl?page=$page&status=$status',
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(
          data: OrderPaginationModel(
            totalData: response.data['data']['totalOrder'],
            data: List.generate(response.data['data']['orders']['data'].length,
                (index) {
              return OrderModel.fromJson(
                  response.data['data']['orders']['data'][index]);
            }),
            finalPage: response.data['data']['orders']['meta']['last_page'],
            page: response.data['data']['orders']['meta']['current_page'],
          ),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> getSellerOrder(BuildContext context,
      {String? status}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.get,
      url: status == null ? sellerOrderUrl : '$sellerOrderUrl?status=$status',
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(
          data: List.generate(data.data['data'].length, (index) {
            return OrderModel.fromJson(data.data['data'][index]);
          }),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> checkout(
    BuildContext context, {
    required List<String> listCartId,
    required List<CourierModel> listCourier,
    required String userShippingId,
    required Map<String, dynamic> paymentMethod,
  }) async {
    Map<String, dynamic> dataFinalBody = {
      "cart_ids": List.generate(listCartId.length, (index) {
        return {
          'id': listCartId[index],
          'courier': listCourier[index].courierCode,
          'courier_type': listCourier[index].type
        };
      }),
      "user_shipping_id": userShippingId,
      "payment_type": paymentMethod['type'],
      "payment_method": paymentMethod['method'],
    };

    if (paymentMethod['type'] == 'cstore') {
      dataFinalBody['store'] = paymentMethod['title'];
    }

    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.post,
      url: orderUrl,
      paramBody: dataFinalBody,
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response, onSuccess: (data) {
      try {
        return ApiReturnValue(
            data: PaymentInstructionModel.fromJson(data.data['data']),
            status: RequestStatus.successRequest);
      } catch (e) {
        return ApiReturnValue(data: null, status: RequestStatus.failedRequest);
      }
    });
  }

  static Future<ApiReturnValue> fetchRates(
      BuildContext context, Map<String, dynamic> dataCart) async {
    final request = http.StreamedRequest('GET', Uri.parse(checkRatesUrl));

    SharedPreferences prefs = await SharedPreferences.getInstance();
    log('request to : $checkRatesUrl');
    log(dataCart.toString());

    request.headers['content-type'] = 'application/json';
    if (prefs.getString('login') != null) {
      request.headers['Authorization'] =
          'Bearer ${json.decode(prefs.getString('login')!)['token']}';
    }

    request.sink
      ..add(utf8.encode(json.encode(dataCart)))
      ..close();

    try {
      final streamedResponse = await request.send();

      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        Map<String, dynamic> dataRaw = json.decode(response.body);

        if (dataRaw['success']) {
          return ApiReturnValue(
              data: CourierGroupingModel.groupingDataCourier(
                  List.generate(dataRaw['pricing'].length, (index) {
                return CourierModel.fromJson(dataRaw['pricing'][index]);
              })),
              status: RequestStatus.successRequest);
        } else {
          return ApiReturnValue(
              data: null, status: RequestStatus.failedRequest);
        }
      } else {
        return ApiReturnValue(data: null, status: RequestStatus.failedRequest);
      }
    } catch (e) {
      return ApiReturnValue(data: null, status: RequestStatus.failedRequest);
    }
  }

  static Future<ApiReturnValue> updateCart(BuildContext context,
      {required String id, required String qty}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.put,
      url: "$cartsUrl/$id/update",
      paramBody: {'qty': qty},
      customHeader: {},
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response);
  }

  static Future<ApiReturnValue> addToCart(BuildContext context,
      {required String id, required String qty}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.post,
      url: cartsUrl,
      paramBody: {'spare_part_id': id, 'qty': qty},
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response);
  }

  static Future<ApiReturnValue> listCart(
    BuildContext context,
  ) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.get,
      url: cartsUrl,
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(
          data: groupingCart(
              List.generate(data.data['data']['data'].length, (index) {
            return CartModel.fromJson(data.data['data']['data'][index]);
          })),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> deleteCart(BuildContext context,
      {required String id}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.delete,
      url: '$cartsUrl/$id/destroy',
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response);
  }
}
