import 'dart:convert';
import 'dart:developer';

import 'package:bandar_motor/shared/cubits/auth_cubit/auth_cubit.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_state.dart';
import 'package:bandar_motor/shared/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatModelPagination {
  List<ChatModel> data = [];
  int page;
  bool isLoadMore;

  ChatModelPagination(
      {required this.data, required this.page, required this.isLoadMore});
}

class ChatModel {
  late String id;
  late String chatId;
  late String message;
  late String type;
  Map<String, dynamic>? attachment;
  late String createdAt;
  late String senderId;
  late Map<String, dynamic> dataChat;

  ChatModel.fromJson(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'];
    chatId = jsonMap['chat_id'];
    message = jsonMap['message'];
    type = jsonMap['type'];
    try {
      attachment = jsonMap['attachment'];
    } catch (e) {
      log('Error parsing product object');
    }
    createdAt = jsonMap['created_at'];
    senderId = jsonMap['user']['id'];

    try {
      dataChat = jsonMap['data'];
    } catch (e) {
      dataChat = json.decode(jsonMap['data']);
    }
  }
}

class ChatListModel {
  late String id;
  late String createdAt;
  ChatModel? lastMessage;
  late UserModel dataUser;

  ChatListModel.fromJson(BuildContext context, Map<String, dynamic> jsonMap) {
    id = jsonMap['id'];
    createdAt = jsonMap['created_by'];
    lastMessage = jsonMap['last_message'] == null
        ? null
        : ChatModel.fromJson(jsonMap['last_message']);

    for (var i = 0; i < jsonMap['participants'].length; i++) {
      AuthState state = BlocProvider.of<AuthCubit>(context).state;
      if (state is AuthLoaded) {
        log(state.data.id);
        if (jsonMap['participants'][i]['user']['id'] != state.data.id) {
          dataUser = UserModel.fromJsonWithoutToken(
              jsonMap['participants'][i]['user'], '');
        }
      }
    }
  }
}
