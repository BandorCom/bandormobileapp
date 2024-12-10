import 'package:bandar_motor/app/chats/chat_data_widget.dart';
import 'package:bandar_motor/app/chats/chat_detail_vm.dart';
import 'package:bandar_motor/app/chats/cubits/chat_cubit.dart';
import 'package:bandar_motor/app/chats/cubits/chat_state.dart';
import 'package:bandar_motor/app/product/cubits/product_cubit.dart';
import 'package:bandar_motor/app/product/cubits/product_state.dart';
import 'package:bandar_motor/app/product/cubits/sparepart_cubit.dart';
import 'package:bandar_motor/app/product/cubits/sparepart_state.dart';
import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/functions/currency_formater.dart';
import 'package:bandar_motor/shared/models/user_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_textfield.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class ChatDetailPage extends StatelessWidget {
  final String id;
  final String? productId;
  final String? productSlug;
  final bool isFromProduct;
  final UserModel user;

  const ChatDetailPage(
      {super.key,
      required this.id,
      required this.user,
      this.isFromProduct = true,
      this.productId,
      this.productSlug});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ChatDetailVM>.reactive(viewModelBuilder: () {
      return ChatDetailVM();
    }, onDispose: (model) {
      // model.pusher.disconnect();
    }, onViewModelReady: (model) {
      model.onLoadChat(context, id: id);
      model.onConfigPusher(context, chatId: id);
      model.onChangeAttachmentId(context,
          isFromProduct: isFromProduct,
          productId: productId,
          productSlug: productSlug);
    }, builder: (context, model, child) {
      return StatusbarWidget(
          customBrightness:
              isDarkTheme(context) ? Brightness.light : Brightness.dark,
          child: Scaffold(
            body: Column(
              children: [
                Container(
                  padding: EdgeInsets.only(
                      left: margin16,
                      right: margin16,
                      bottom: margin24 / 2,
                      top: MediaQuery.of(context).padding.top + margin8),
                  child: Row(
                    children: [
                      GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Icon(Icons.arrow_back,
                              color: isDarkTheme(context)
                                  ? Colors.white
                                  : Colors.black87)),
                      SizedBox(
                        width: margin24 / 2,
                      ),
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isDarkTheme(context)
                                ? Colors.white12
                                : Colors.black12,
                            image: DecorationImage(
                                image: NetworkImage(
                                    '$baseUrlStorage/${user.avatar}'),
                                fit: BoxFit.cover)),
                      ),
                      SizedBox(
                        width: margin24 / 2,
                      ),
                      Expanded(
                          child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user.name,
                            style:
                                mainBodyFont(context, type: FontBodyType.body3)
                                    .copyWith(fontWeight: FontWeight.bold),
                          ),
                          // RichText(
                          //     text: TextSpan(children: [
                          //   TextSpan(
                          //       text: '1 ',
                          //       style: mainBody5.copyWith(
                          //           color: Theme.of(context).primaryColor,
                          //           fontWeight: FontWeight.bold)),
                          //   TextSpan(
                          //       text: 'Produk',
                          //       style:
                          //           mainBody5.copyWith(color: Colors.black54)),
                          //   TextSpan(
                          //       text: ' 3 ',
                          //       style: mainBody5.copyWith(
                          //           color: Theme.of(context).primaryColor,
                          //           fontWeight: FontWeight.bold)),
                          //   TextSpan(
                          //       text: 'Sparepart Dijual',
                          //       style:
                          //           mainBody5.copyWith(color: Colors.black54))
                          // ])),
                          // SizedBox(
                          //   height: margin4,
                          // ),
                          // Row(
                          //   children: [
                          //     const Icon(Icons.location_on,
                          //         size: 14, color: Colors.black54),
                          //     Text('Bandung', style: mainBody5)
                          //   ],
                          // )
                        ],
                      ))
                    ],
                  ),
                ),
                Expanded(
                    child: BlocBuilder<ChatCubit, ChatState>(
                        bloc: model.chatCubit,
                        builder: (context, state) {
                          if (state is ChatLoaded) {
                            return ListView(
                              padding: EdgeInsets.zero,
                              reverse: true,
                              children: List.generate(state.data.data.length,
                                  (index) {
                                return ChatDataWidget(
                                    data: state.data.data[index]);
                              }),
                            );
                          } else if (state is ChatLoading) {
                            return Center(
                              child: CircularProgressIndicator(
                                color: Theme.of(context).primaryColor,
                              ),
                            );
                          } else {
                            return Container();
                          }
                        })),
                Container(
                    padding: EdgeInsets.only(
                        left: margin16,
                        right: margin16,
                        top: margin8,
                        bottom:
                            MediaQuery.of(context).padding.bottom + margin16),
                    child: Column(
                      children: [
                        model.attachmentId == null
                            ? Container()
                            : isFromProduct
                                ? Container(
                                    margin: EdgeInsets.only(bottom: margin8),
                                    child:
                                        BlocBuilder<ProductCubit, ProductState>(
                                      bloc: model.productCubit,
                                      builder: (context, state) {
                                        return Container(
                                          padding: EdgeInsets.all(margin8),
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              color: Theme.of(context)
                                                  .primaryColor
                                                  .withOpacity(0.2)),
                                          child: state is ProductDetailLoaded
                                              ? Row(
                                                  children: [
                                                    Container(
                                                      width: 45,
                                                      height: 45,
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(8),
                                                          color: Colors.white12,
                                                          image: DecorationImage(
                                                              fit: BoxFit.cover,
                                                              image: NetworkImage(
                                                                  '$baseUrlStorage/${state.data.thumbnailUrl}'))),
                                                    ),
                                                    SizedBox(
                                                      width: margin8,
                                                    ),
                                                    Expanded(
                                                        child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          state.data.name,
                                                          style: mainBodyFont(
                                                                  context,
                                                                  type:
                                                                      FontBodyType
                                                                          .body5)
                                                              .copyWith(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold),
                                                        ),
                                                        Text(
                                                          moneyChanger(
                                                              state.data.price),
                                                          style: mainBodyFont(
                                                              context,
                                                              type: FontBodyType
                                                                  .body5),
                                                        )
                                                      ],
                                                    )),
                                                    SizedBox(
                                                      width: margin8,
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        model.onChangeAttachmentId(
                                                            context,
                                                            isFromProduct:
                                                                isFromProduct,
                                                            productId: null,
                                                            productSlug: null);
                                                      },
                                                      child: const Icon(
                                                        Icons.close,
                                                        color: Colors.red,
                                                      ),
                                                    )
                                                  ],
                                                )
                                              : state is ProductLoading
                                                  ? SizedBox(
                                                      width: 20,
                                                      height: 20,
                                                      child:
                                                          CircularProgressIndicator(
                                                        color: Theme.of(context)
                                                            .primaryColor,
                                                      ),
                                                    )
                                                  : Container(),
                                        );
                                      },
                                    ),
                                  )
                                : Container(
                                    margin: EdgeInsets.only(bottom: margin8),
                                    child: BlocBuilder<SparepartCubit,
                                        SparepartState>(
                                      bloc: model.sparepartCubit,
                                      builder: (context, state) {
                                        return Container(
                                          padding: EdgeInsets.all(margin8),
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              color: Theme.of(context)
                                                  .primaryColor
                                                  .withOpacity(0.2)),
                                          child: state is SparepartDetailLoaded
                                              ? Row(
                                                  children: [
                                                    Container(
                                                      width: 45,
                                                      height: 45,
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(8),
                                                          color: Colors.white12,
                                                          image: DecorationImage(
                                                              fit: BoxFit.cover,
                                                              image: NetworkImage(
                                                                  '$baseUrlStorage/${state.data.thumbnailUrl}'))),
                                                    ),
                                                    SizedBox(
                                                      width: margin8,
                                                    ),
                                                    Expanded(
                                                        child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          state.data.name,
                                                          style: mainBodyFont(
                                                                  context,
                                                                  type:
                                                                      FontBodyType
                                                                          .body5)
                                                              .copyWith(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold),
                                                        ),
                                                        Text(
                                                          moneyChanger(
                                                              state.data.price),
                                                          style: mainBodyFont(
                                                              context,
                                                              type: FontBodyType
                                                                  .body5),
                                                        )
                                                      ],
                                                    )),
                                                    SizedBox(
                                                      width: margin8,
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        model.onChangeAttachmentId(
                                                            context,
                                                            isFromProduct:
                                                                isFromProduct,
                                                            productId: null,
                                                            productSlug: null);
                                                      },
                                                      child: const Icon(
                                                        Icons.close,
                                                        color: Colors.red,
                                                      ),
                                                    )
                                                  ],
                                                )
                                              : state is SparepartLoading
                                                  ? SizedBox(
                                                      width: 20,
                                                      height: 20,
                                                      child:
                                                          CircularProgressIndicator(
                                                        color: Theme.of(context)
                                                            .primaryColor,
                                                      ),
                                                    )
                                                  : Container(),
                                        );
                                      },
                                    ),
                                  ),
                        IntrinsicHeight(
                          child: Row(
                            children: [
                              Expanded(
                                  child: CustomTextfield(
                                controller: model.chatController,
                                hintText: 'Pesan Anda..',
                              )),
                              SizedBox(
                                width: margin16,
                              ),
                              // AspectRatio(
                              //   aspectRatio: 1,
                              //   child: Container(
                              //     width: double.infinity,
                              //     height: double.infinity,
                              //     decoration: BoxDecoration(
                              //         borderRadius: BorderRadius.circular(8),
                              //         border: Border.all(
                              //             color: Theme.of(context).primaryColor)),
                              //     alignment: Alignment.center,
                              //     child: Icon(
                              //       Icons.camera_alt,
                              //       color: Theme.of(context).primaryColor,
                              //     ),
                              //   ),
                              // ),
                              // SizedBox(
                              //   width: margin8,
                              // ),
                              AspectRatio(
                                aspectRatio: 1,
                                child: GestureDetector(
                                  onTap: () {
                                    model.onSendMessage(context, chatId: id);
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    height: double.infinity,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        color: Theme.of(context).primaryColor),
                                    alignment: Alignment.center,
                                    child: const Icon(Icons.send,
                                        color: Colors.white),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ))
              ],
            ),
          ));
    });
  }
}
