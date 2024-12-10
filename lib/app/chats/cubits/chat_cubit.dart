import 'dart:developer';

import 'package:bandar_motor/app/chats/chat_service.dart';
import 'package:bandar_motor/app/chats/cubits/chat_state.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_cubit.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_state.dart';
import 'package:bandar_motor/shared/models/chat_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());

  addChat(ChatModel data) {
    ChatState state = this.state;
    if (state is ChatLoaded) {
      List<ChatModel> dataFinal = state.data.data;
      dataFinal.removeLast();
      dataFinal.insert(0, data);
      emit(ChatLoading());
      emit(ChatLoaded(ChatModelPagination(
          data: dataFinal,
          page: state.data.page,
          isLoadMore: state.data.isLoadMore)));

      log('added chat');
    }
  }

  onLoadDataChat(BuildContext context,
      {required String id, ChatLoaded? state, bool isSilentUpdate = false}) {
    if (state == null) {
      if (!isSilentUpdate) {
        emit(ChatLoading());
      }
    }

    ChatService.fetchDataChat(context,
            id: id,
            page: state == null ? '1' : (state.data.page + 1).toString())
        .then((value) {
      if (value.status == RequestStatus.successRequest) {
        //read function
        AuthState authState = BlocProvider.of<AuthCubit>(context).state;
        if (authState is AuthLoaded) {
          ChatModelPagination dataTemp = value.data;

          for (var i = 0; i < dataTemp.data.length; i++) {
            if (authState.data.id != dataTemp.data[i].senderId) {
              if (dataTemp.data[i].dataChat['seenBy'].isEmpty) {
                ChatService.readChat(context, id: dataTemp.data[i].id);
              }
            }
          }
        }

        if (state == null) {
          if (isSilentUpdate) {
            emit(ChatLoading());
          }
          emit(ChatLoaded(value.data));
        } else {
          ChatModelPagination data = value.data;

          List<ChatModel> dataFinal = state.data.data;
          dataFinal.addAll(data.data);

          data.data = dataFinal;

          emit(ChatLoading());
          emit(ChatLoaded(data));
        }
      } else {
        if (state == null) {
          emit(ChatFailed());
        }
      }
    });
  }

  onLoadDataListChat(BuildContext context) {
    emit(ChatLoading());
    ChatService.fetchDataListChat(
      context,
    ).then((value) {
      if (value.status == RequestStatus.successRequest) {
        emit(ChatListLoaded(value.data));
      } else {
        emit(ChatFailed());
      }
    });
  }
}
