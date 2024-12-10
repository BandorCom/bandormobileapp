import 'package:bandar_motor/app/chats/cubits/chat_cubit.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_cubit.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class ChatListVM extends BaseViewModel {
  ChatCubit chatCubit = ChatCubit();

  onLoadDataChatList(BuildContext context) {
    chatCubit.onLoadDataListChat(context);
  }

  bool isSender(BuildContext context, String id) {
    AuthState state = BlocProvider.of<AuthCubit>(context).state;
    if (state is AuthLoaded) {
      return state.data.id == id;
    }

    return false;
  }
}
