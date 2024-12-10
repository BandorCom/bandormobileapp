import 'package:bandar_motor/app/product/product_detail_page.dart';
import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_cubit.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_state.dart';
import 'package:bandar_motor/shared/functions/date_helper.dart';
import 'package:bandar_motor/shared/models/chat_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatDataWidget extends StatelessWidget {
  final ChatModel data;
  const ChatDataWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
        bloc: BlocProvider.of<AuthCubit>(context),
        builder: (context, state) {
          if (state is AuthLoaded) {
            return Align(
              alignment: state.data.id == data.senderId
                  ? Alignment.centerRight
                  : Alignment.centerLeft,
              child: Container(
                margin: EdgeInsets.only(
                    bottom: margin8, left: margin16, right: margin16),
                constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width * 0.6,
                    minWidth: 0),
                padding: EdgeInsets.symmetric(
                    vertical: margin8, horizontal: margin16),
                decoration: state.data.id == data.senderId
                    ? BoxDecoration(
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(8),
                            bottomLeft: Radius.circular(8),
                            topRight: Radius.circular(8)),
                        color: Colors.grey.withOpacity(0.2))
                    : BoxDecoration(
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(8),
                            bottomRight: Radius.circular(8),
                            topRight: Radius.circular(8)),
                        color: Theme.of(context).primaryColor.withOpacity(0.3)),
                child: Column(
                  crossAxisAlignment: state.data.id == data.senderId
                      ? CrossAxisAlignment.end
                      : CrossAxisAlignment.start,
                  children: [
                    data.attachment == null
                        ? const SizedBox()
                        : Container(
                            margin: EdgeInsets.only(bottom: margin8),
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) => ProductDetailPage(
                                            id: data.attachment!['slug'])));
                              },
                              child: Container(
                                  padding: EdgeInsets.all(margin8),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: Theme.of(context)
                                          .primaryColor
                                          .withOpacity(0.2)),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 45,
                                        height: 45,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            color: Colors.white12,
                                            image: DecorationImage(
                                                fit: BoxFit.cover,
                                                image: NetworkImage(
                                                    '$baseUrlStorage/${data.attachment!['thumbnail_url']}'))),
                                      ),
                                      SizedBox(
                                        width: margin8,
                                      ),
                                      Expanded(
                                          child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            state.data.name,
                                            style: mainBodyFont(context,
                                                    type: FontBodyType.body5)
                                                .copyWith(
                                                    fontWeight:
                                                        FontWeight.bold),
                                          ),
                                          Text(
                                            data.attachment!['name'],
                                            style: mainBodyFont(context,
                                                type: FontBodyType.body5),
                                          )
                                        ],
                                      )),
                                    ],
                                  )),
                            )),
                    Text(
                      data.message,
                      style: mainBodyFont(context, type: FontBodyType.body5),
                    ),
                    SizedBox(
                      height: margin4,
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${dateToReadable(data.createdAt.substring(0, 10))} ${data.createdAt.substring(11, 16)}',
                          style: mainBodyFont(context,
                              type: FontBodyType.body7, textOpacity: 0.54),
                        ),
                        state.data.id == data.senderId
                            ? Container(
                                margin: EdgeInsets.only(left: margin8),
                                child: Icon(
                                    data.dataChat['seenBy'].isEmpty
                                        ? Icons.check
                                        : Icons.done_all_rounded,
                                    color: data.dataChat['seenBy'].isEmpty
                                        ? Colors.grey
                                        : Colors.green,
                                    size: 14),
                              )
                            : Container()
                      ],
                    ),
                  ],
                ),
              ),
            );
          } else {
            return Container();
          }
        });
  }
}
