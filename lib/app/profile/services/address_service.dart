import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/api/api_function.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/models/address_model.dart';
import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

class AddressService {
  static Future<ApiReturnValue> getDetailAddress(BuildContext context,
      {required String latitude, required String longitude}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        method: RequestMethod.get,
        url: '$reverseGeocodingUrl?lat=$latitude&lon=$longitude&format=json',
        isSessionValidation: false,
        auth: true);

    return parsingFromAPI(response, byPassStatus: true, onSuccess: (data) {
      return ApiReturnValue(
          data: AddressOsmModel.fromJson(data.data),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> searchAddress(BuildContext context,
      {required String query}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(context,
        url:
            '$addressSearchAPIUrl?text=$query&lang=id&limit=10&format=json&apiKey=$geoApifyAPIKey',
        method: RequestMethod.get,
        auth: false);

    return parsingFromAPI(response, byPassStatus: true, onSuccess: (data) {
      return ApiReturnValue(
          data: List.generate(data.data['results'].length, (index) {
            return AddressSearchModel.fromJson(data.data['results'][index]);
          }),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> saveAddress(BuildContext context,
      {String? id,
      required String name,
      required String contactName,
      required String contactPhone,
      required String address,
      required String note,
      required String postalCode,
      required LatLng selectedCoordinate,
      required String label,
      required String type}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: id == null ? RequestMethod.post : RequestMethod.put,
      url: id == null ? addressAPIUrl : '$addressAPIUrl/$id',
      customHeader: id == null ? null : {},
      paramBody: {
        "name": name,
        "contact_name": contactName,
        "contact_phone": contactPhone,
        "address": address,
        "note": note,
        "postal_code": postalCode,
        "latitude": selectedCoordinate.latitude.toString(),
        "longitude": selectedCoordinate.longitude.toString(),
        "type": type,
        "label": label
      },
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response);
  }

  static Future<ApiReturnValue> listAddress(
    BuildContext context,
  ) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.get,
      url: addressAPIUrl,
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response, onSuccess: (data) {
      AddressModel? origin;
      List<AddressModel> destination = [];

      for (var i = 0; i < data.data['data']['data'].length; i++) {
        AddressModel dataTemp =
            AddressModel.fromJson(data.data['data']['data'][i]);

        if (!dataTemp.isOrigin) {
          destination.add(dataTemp);
        } else {
          origin = dataTemp;
        }
      }

      return ApiReturnValue(
          data: [destination, origin], status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> deleteAddress(BuildContext context,
      {required String id}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.delete,
      url: '$addressAPIUrl/$id',
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(
      response,
    );
  }
}
