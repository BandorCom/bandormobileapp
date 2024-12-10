import 'dart:convert';
import 'dart:developer';

import 'package:bandar_motor/app/chats/chat_service.dart';
import 'package:bandar_motor/app/chats/cubits/chat_cubit.dart';
import 'package:bandar_motor/app/chats/cubits/chat_state.dart';
import 'package:bandar_motor/app/product/cubits/product_cubit.dart';
import 'package:bandar_motor/app/product/cubits/sparepart_cubit.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_cubit.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_state.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';
import 'package:stacked/stacked.dart';

class ChatDetailVM extends BaseViewModel {
  PusherChannelsFlutter pusher = PusherChannelsFlutter.getInstance();

  ProductCubit productCubit = ProductCubit();
  SparepartCubit sparepartCubit = SparepartCubit();

  TextEditingController chatController = TextEditingController();
  String? attachmentId;

  ChatCubit chatCubit = ChatCubit();

  onConfigPusher(
    BuildContext context, {
    required String chatId,
  }) async {
    AuthState state = BlocProvider.of<AuthCubit>(context).state;
    if (state is AuthLoaded) {
      try {
        await pusher.init(
          apiKey: '444a41873278ba4a2f74',
          cluster: 'ap1',
          onConnectionStateChange: onConnectionStateChange,
          onError: onError,
          onSubscriptionSucceeded: (channelName, data) {
            PusherMember? me = pusher.getChannel(channelName)?.me;
            log(me!.userId);
          },
          onEvent: (event) {
            chatCubit.onLoadDataChat(context, id: chatId, isSilentUpdate: true);

            // ChatModel chatTemp =
            //     ChatModel.fromJson(json.decode(event.data.toString()));
            // chatCubit.addChat(chatTemp);
            // try {
            //   final onEventResponse =
            //       MessagesSpecificUserOnEventMessageSentResponse.fromRawJson(
            //     event.data.toString(),
            //   );

            //   log("onEvent, statusCode: 200");

            //   if (onEventResponse.message != null) {
            //     log("onEvent, onEventResponse.message != null");
            //     if (onEventResponse.message!.userId !=
            //         widget.parcelable.authorId) {
            //       const uuid = Uuid();
            //       _addMessageFromReceive(_textMessageReal(
            //         authorId: onEventResponse.message!.userId,
            //         authorFirstName: onEventResponse.message!.user.name,
            //         createdAtMiliSecSinceEpoch:
            //             onEventResponse.message!.createdAt.millisecondsSinceEpoch,
            //         id: uuid.v1(),
            //         status: types.Status.sending,
            //         text: onEventResponse.message!.message,
            //       ));
            //     }
            //   }
            // } catch (e, stacktrace) {
            //   log("onEvent, error: ${e.toString()}");
            //   log("onEvent, stacktrace: $stacktrace");
            // }
          },
          onSubscriptionError: onSubscriptionError,
          onDecryptionFailure: onDecryptionFailure,
          onMemberAdded: onMemberAdded,
          onMemberRemoved: onMemberRemoved,
          onAuthorizer: (channelName, socketId, options) {
            AuthState state = BlocProvider.of<AuthCubit>(context).state;

            if (state is AuthLoaded) {
              var channelData = '{"user_id": "${state.data.id}"}';

              var key = utf8.encode('c34c42abd5bc8ad767f3');
              var bytes = utf8.encode('$socketId:$channelName:$channelData');

              var hmacSha256 = Hmac(sha256, key); // HMAC-SHA256
              var digest = hmacSha256.convert(bytes);

              return {
                'auth': '444a41873278ba4a2f74:${digest.toString()}',
                "channel_data": channelData,
                "socket_id": socketId,
                "channel_name": channelName,
              };
            }
          },
        );
        await pusher.subscribe(channelName: 'private-chat.$chatId');

        await pusher.connect();
      } catch (e) {
        log('messages_specific_user_page, subscription(), error: $e');
      }
    }
  }

  void onConnectionStateChange(dynamic currentState, dynamic previousState) {
    log("Connection: $currentState");
  }

  void onError(String message, int? code, dynamic e) {
    log("onError: $message\n|code: $code\n|exception: $e");
  }

  void onSubscriptionError(String message, dynamic e) {
    log("onSubscriptionError: $message Exception: $e");
  }

  void onDecryptionFailure(String event, String reason) {
    log("onDecryptionFailure: $event reason: $reason");
  }

  void onMemberAdded(String channelName, PusherMember member) {
    log("onMemberAdded: $channelName user: $member");
  }

  void onMemberRemoved(String channelName, PusherMember member) {
    log("onMemberRemoved: $channelName user: $member");
  }

  onChangeAttachmentId(BuildContext context,
      {String? productId, String? productSlug, required bool isFromProduct}) {
    if (productSlug != null) {
      if (isFromProduct) {
        productCubit.onLoadDetailProduct(context, id: productSlug);
      } else {
        sparepartCubit.onLoadDetailSparepart(context, id: productSlug);
      }
    }
    attachmentId = productId;
    notifyListeners();
  }

  onLoadChat(BuildContext context, {required String id}) {
    ChatState state = chatCubit.state;
    chatCubit.onLoadDataChat(context,
        id: id, state: state is ChatLoaded ? state : null);
  }

  onSendMessage(BuildContext context, {required String chatId}) {
    if (chatController.text.isEmpty) {
    } else {
      ChatService.sendMessage(context,
              chatId: chatId,
              message: chatController.text,
              attachment: attachmentId)
          .then((value) {
        if (value.status == RequestStatus.successRequest) {
          chatCubit.onLoadDataChat(context, id: chatId, isSilentUpdate: true);
          chatController.clear();
          onChangeAttachmentId(context,
              productId: null, productSlug: null, isFromProduct: true);
        } else {
          showSnackbar(context,
              title: 'Failed', message: 'failed', customColor: Colors.orange);
        }
      });
    }
  }
}
