import 'package:bandar_motor/app/chats/chat_detail_page.dart';
import 'package:bandar_motor/app/chats/chat_list_vm.dart';
import 'package:bandar_motor/app/chats/cubits/chat_cubit.dart';
import 'package:bandar_motor/app/chats/cubits/chat_state.dart';
import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/functions/date_helper.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_textfield.dart';
import 'package:bandar_motor/shared/widgets/failed_data_widget.dart';
import 'package:bandar_motor/shared/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ChatListVM>.reactive(viewModelBuilder: () {
      return ChatListVM();
    }, onViewModelReady: (model) {
      model.onLoadDataChatList(context);
    }, builder: (context, model, child) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + margin16,
              left: margin16,
              right: margin16,
            ),
            child: Text(
              'Chats',
              style: mainBodyFont(context)
                  .copyWith(fontSize: 26, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
            height: margin16,
          ),
          Expanded(
              child: BlocBuilder<ChatCubit, ChatState>(
                  bloc: model.chatCubit,
                  builder: (context, state) {
                    if (state is ChatLoading) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: Theme.of(context).primaryColor,
                        ),
                      );
                    } else if (state is ChatListLoaded) {
                      if (state.data.isEmpty) {
                        return const NoDataWidget();
                      }

                      return Column(
                        children: [
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: margin16),
                            child: const CustomTextfield(
                              hintText: 'Cari Chat..',
                              prefixWidget: Icon(Icons.search),
                            ),
                          ),
                          SizedBox(
                            height: margin16,
                          ),
                          Expanded(
                            child: ListView(
                              padding: EdgeInsets.zero,
                              children:
                                  List.generate(state.data.length, (index) {
                                return GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) => ChatDetailPage(
                                                id: state.data[index].id,
                                                user: state
                                                    .data[index].dataUser)));
                                  },
                                  child: Container(
                                    padding: EdgeInsets.all(margin16),
                                    margin: EdgeInsets.only(
                                        right: margin16,
                                        left: margin16,
                                        bottom: index == 9 ? 110 : 0,
                                        top: index == 0 ? 0 : margin8),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        color: Colors.transparent,
                                        border: Border.all(
                                            color: isDarkTheme(context)
                                                ? Colors.white12
                                                : Colors.black12)),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 45,
                                          height: 45,
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: isDarkTheme(context)
                                                  ? Colors.white12
                                                  : Colors.black12,
                                              image: DecorationImage(
                                                  image: NetworkImage(
                                                    '$baseUrlStorage/${state.data[index].dataUser.avatar}',
                                                  ),
                                                  fit: BoxFit.cover)),
                                        ),
                                        SizedBox(
                                          width: margin16,
                                        ),
                                        Expanded(
                                            child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              state.data[index].dataUser.name,
                                              style: mainBodyFont(context)
                                                  .copyWith(
                                                      fontWeight:
                                                          FontWeight.bold),
                                            ),
                                            Row(
                                              children: [
                                                model.isSender(
                                                        context,
                                                        state
                                                            .data[index]
                                                            .lastMessage!
                                                            .senderId)
                                                    ? Container(
                                                        margin: EdgeInsets.only(
                                                            right: margin4),
                                                        child: Icon(
                                                          state
                                                                  .data[index]
                                                                  .lastMessage!
                                                                  .dataChat[
                                                                      'seenBy']
                                                                  .isEmpty
                                                              ? Icons.check
                                                              : Icons
                                                                  .done_all_rounded,
                                                          color: state
                                                                  .data[index]
                                                                  .lastMessage!
                                                                  .dataChat[
                                                                      'seenBy']
                                                                  .isEmpty
                                                              ? Colors.grey
                                                              : Colors.green,
                                                          size: 16,
                                                        ),
                                                      )
                                                    : Container(),
                                                Expanded(
                                                  child: Text(
                                                      state.data[index]
                                                                  .lastMessage ==
                                                              null
                                                          ? ''
                                                          : state
                                                              .data[index]
                                                              .lastMessage!
                                                              .message,
                                                      style: mainBodyFont(
                                                          context,
                                                          type: FontBodyType
                                                              .body5,
                                                          textOpacity: 0.54)),
                                                ),
                                              ],
                                            )
                                          ],
                                        )),
                                        SizedBox(
                                          width: margin4,
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              state.data[index].lastMessage ==
                                                      null
                                                  ? ''
                                                  : "${dateToReadable(state.data[index].lastMessage!.createdAt.substring(0, 10))}, ${state.data[index].lastMessage!.createdAt.substring(11, 16)}",
                                              style: mainBodyFont(
                                                context,
                                                type: FontBodyType.body6,
                                              ),
                                            ),
                                            SizedBox(
                                              height: margin4,
                                            ),
                                            model.isSender(
                                                    context,
                                                    state.data[index]
                                                        .lastMessage!.senderId)
                                                ? Container()
                                                : Container(
                                                    width: 20,
                                                    height: 20,
                                                    decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: Theme.of(context)
                                                            .primaryColor),
                                                  )
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ),
                        ],
                      );
                    } else {
                      return FailedDataWidget(
                        onRetry: () {
                          model.onLoadDataChatList(context);
                        },
                      );
                    }
                  })),
        ],
      );
    });
  }
}
