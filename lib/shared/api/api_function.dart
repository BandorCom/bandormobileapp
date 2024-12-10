import 'dart:developer';

import 'package:bandar_motor/shared/api/api_helper.dart';

String? parsingErrorMessage(dynamic jsonMap) {
  String? returnValue;
  log('kesini tau');
  try {
    Map<String, dynamic> dataRaw = jsonMap as Map<String, dynamic>;
    returnValue = dataRaw['message'];
  } catch (e) {
    log(e.toString());
  }

  return returnValue;
}

ApiReturnValue parsingFromAPI(ApiReturnValue value,
    {ApiReturnValue Function(ApiReturnValue data)? onSuccess,
    ApiReturnValue Function(ApiReturnValue data)? onFailed,
    ApiReturnValue Function(ApiReturnValue data)? overrideSuccess,
    bool byPassStatus = false}) {
  if (value.status == RequestStatus.successRequest) {
    if (byPassStatus) {
      if (onSuccess != null) {
        return onSuccess(value);
      } else {
        return ApiReturnValue(data: null, status: RequestStatus.successRequest);
      }
    } else {
      if (overrideSuccess != null) {
        return overrideSuccess(value);
      } else {
        if (value.data['meta']['status'] == 'success') {
          if (onSuccess != null) {
            return onSuccess(value);
          } else {
            return ApiReturnValue(
                data: null, status: RequestStatus.successRequest);
          }
        } else {
          if (onFailed != null) {
            return onFailed(value);
          } else {
            return ApiReturnValue(
                data: parsingErrorMessage(value.data),
                status: RequestStatus.failedRequest);
          }
        }
      }
    }
  } else {
    return ApiReturnValue(
        data: parsingErrorMessage(value.data), status: value.status);
  }
}

String urlParamBuilder(String baseUrl, Map<String, String?> param) {
  String finalUrl = baseUrl;

  List<String> listKey = param.keys.toList();

  for (var i = 0; i < listKey.length; i++) {
    finalUrl =
        '$finalUrl${i == 0 ? '?' : '&'}${listKey[i]}=${param[listKey[i]] ?? ''}';
  }

  return finalUrl;
}
