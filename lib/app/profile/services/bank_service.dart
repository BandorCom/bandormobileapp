import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/api/api_function.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/models/bank_model.dart';
import 'package:flutter/material.dart';

class BankService {
  static Future<ApiReturnValue> saveBankData(BuildContext context,
      {String? id,
      required String bankName,
      required String accountNumber,
      required String name}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: id == null ? RequestMethod.post : RequestMethod.put,
      url: id == null ? bankAPIUrl : '$bankAPIUrl/$id',
      customHeader: id == null ? null : {},
      paramBody: {
        "account_number": accountNumber,
        "account_holder_name": name,
        "bank_name": bankName
      },
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response);
  }

  static Future<ApiReturnValue> listBank(
    BuildContext context,
  ) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.get,
      url: bankAPIUrl,
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response, onSuccess: (data) {
      return ApiReturnValue(
          data: data.data['data'] == null
              ? null
              : data.data['data'].isEmpty
                  ? null
                  : BankModel.fromJson(data.data['data'][0]),
          status: RequestStatus.successRequest);
    });
  }
}
