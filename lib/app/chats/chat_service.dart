import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/api/api_function.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/models/chat_model.dart';
import 'package:flutter/material.dart';

class ChatService {
  static Future<ApiReturnValue> sendMessage(
    BuildContext context, {
    required String chatId,
    required String message,
    String? attachment,
  }) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.post,
      url: messageUrl,
      paramBody: attachment == null
          ? {
              'chat_id': chatId,
              'message': message,
              'type': 'message',
            }
          : {
              'chat_id': chatId,
              'message': message,
              'type': 'message',
              'attachment': attachment
            },
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response, byPassStatus: true);
  }

  static Future<ApiReturnValue> readChat(BuildContext context,
      {required String id}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.get,
      url: '$chatReadUrl/$id',
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response, byPassStatus: true, onSuccess: (data) {
      return ApiReturnValue(
          data: data.data['data']['id'], status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> createChatRoom(BuildContext context,
      {required String id}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.post,
      url: chatUrl,
      paramBody: {'user_id': id},
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(
      response,
      byPassStatus: true,
      onSuccess: (data) {
        return ApiReturnValue(
            data: data.data['data']['id'],
            status: RequestStatus.successRequest);
      },
    );
  }

  static Future<ApiReturnValue> fetchDataChat(BuildContext context,
      {required String id, required String page}) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.get,
      url: '$messageUrl?page=$page&chat_id=$id',
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response, byPassStatus: true, onSuccess: (data) {
      return ApiReturnValue(
          data: ChatModelPagination(
              data: List.generate(data.data['data'].length, (index) {
                return ChatModel.fromJson(data.data['data'][index]);
              }),
              isLoadMore: data.data['data'].isNotEmpty,
              page: int.parse(page)),
          status: RequestStatus.successRequest);
    });
  }

  static Future<ApiReturnValue> fetchDataListChat(
    BuildContext context,
  ) async {
    ApiReturnValue<dynamic> response = await ApiReturnValue.httpRequest(
      context,
      method: RequestMethod.get,
      url: chatUrl,
      exceptionStatusCode: [201],
    );

    return parsingFromAPI(response, byPassStatus: true, onSuccess: (data) {
      return ApiReturnValue(
          data: List.generate(data.data['data']['data'].length, (index) {
            return ChatListModel.fromJson(
                context, data.data['data']['data'][index]);
          }),
          status: RequestStatus.successRequest);
    });
  }
}
