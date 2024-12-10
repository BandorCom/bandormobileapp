import 'package:bandar_motor/app/order/order_detail_vm.dart';
import 'package:bandar_motor/app/order/widgets/order_delivery_bottomsheet.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/order_cubit.dart';
import 'package:bandar_motor/shared/functions/currency_formater.dart';
import 'package:bandar_motor/shared/models/order_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:bandar_motor/shared/widgets/failed_data_widget.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class SellerOrderDetailPage extends StatelessWidget {
  final String id;
  final bool isSeller;

  const SellerOrderDetailPage(
      {super.key, required this.id, this.isSeller = true});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<OrderDetailVM>.reactive(viewModelBuilder: () {
      return OrderDetailVM();
    }, onViewModelReady: (model) {
      model.onLoadDetailOrder(context, id);
    }, builder: (context, model, child) {
      return StatusbarWidget(
          child: Scaffold(
        body: Column(
          children: [
            Container(
              padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top + margin16,
                  left: margin16,
                  right: margin16,
                  bottom: margin16),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(
                      Icons.arrow_back,
                      color:
                          isDarkTheme(context) ? Colors.white : Colors.black87,
                    ),
                  ),
                  SizedBox(
                    width: margin8,
                  ),
                  Expanded(
                      child: Text(
                    'Detail Pesanan',
                    style: mainBodyFont(context, type: FontBodyType.body3)
                        .copyWith(fontWeight: FontWeight.bold),
                  ))
                ],
              ),
            ),
            Expanded(
                child: BlocBuilder<OrderCubit, FetchState>(
                    bloc: model.orderCubit,
                    builder: (context, state) {
                      if (state is FetchLoading) {
                        return Center(
                          child: CircularProgressIndicator(
                            color: primaryColor,
                          ),
                        );
                      } else if (state is OrderDetailLoaded) {
                        OrderModel data = state.data;

                        return Column(
                          children: [
                            Expanded(
                                child: RefreshIndicator(
                              onRefresh: () async {
                                model.onLoadDetailOrder(context, id);
                              },
                              child: ListView(
                                padding: EdgeInsets.zero,
                                children: [
                                  SizedBox(
                                    height: margin8,
                                  ),
                                  Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: margin16),
                                      child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Status Pesanan',
                                              style: mainBodyFont(context,
                                                      type: FontBodyType.body3)
                                                  .copyWith(
                                                      fontWeight:
                                                          FontWeight.bold),
                                            ),
                                            SizedBox(
                                              height: margin16,
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  'Status',
                                                  style: mainBodyFont(context,
                                                      textOpacity: 0.54),
                                                ),
                                                model.getOrderLabel(data.status)
                                              ],
                                            ),
                                            SizedBox(
                                              height: margin4,
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  'Nomor Invoice',
                                                  style: mainBodyFont(context,
                                                      textOpacity: 0.54),
                                                ),
                                                Text(
                                                  data.orderNumber,
                                                  style: mainBodyFont(context,
                                                      type: FontBodyType.body5),
                                                )
                                              ],
                                            ),
                                          ])),
                                  SizedBox(
                                    height: margin16,
                                  ),
                                  Container(
                                    width: double.infinity,
                                    height: 1,
                                    color: Colors.black12,
                                  ),
                                  SizedBox(
                                    height: margin16,
                                  ),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: margin16),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Produk Pesanan',
                                          style: mainBodyFont(context,
                                                  type: FontBodyType.body3)
                                              .copyWith(
                                                  fontWeight: FontWeight.bold),
                                        ),

                                        data.data.isEmpty
                                            ? Container(
                                                margin: EdgeInsets.only(
                                                    top: margin8,
                                                    bottom: margin16),
                                                child: Text(
                                                  'Data Produk tidak ditemukan',
                                                  style: mainBodyFont(context,
                                                          textOpacity: 0.54,
                                                          type: FontBodyType
                                                              .body5)
                                                      .copyWith(
                                                          fontStyle:
                                                              FontStyle.italic),
                                                ),
                                              )
                                            : Column(
                                                children: List.generate(
                                                    data.data.length, (index) {
                                                  return Container(
                                                    margin: EdgeInsets.only(
                                                        top: margin8,
                                                        bottom: index ==
                                                                data.data
                                                                        .length -
                                                                    1
                                                            ? margin16
                                                            : 0),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Expanded(
                                                                child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Text(
                                                                  data
                                                                      .data[
                                                                          index]
                                                                      .name,
                                                                  style: mainBodyFont(
                                                                      context),
                                                                ),
                                                                SizedBox(
                                                                  height:
                                                                      margin4,
                                                                ),
                                                                Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    Text(
                                                                      '${data.data[index].qty} x ${moneyChanger(data.data[index].price)}',
                                                                      style: mainBodyFont(
                                                                          context,
                                                                          type: FontBodyType
                                                                              .body5,
                                                                          textOpacity:
                                                                              0.54),
                                                                    ),
                                                                    Text(
                                                                      moneyChanger(data
                                                                              .data[index]
                                                                              .price *
                                                                          data.data[index].qty),
                                                                      style: mainBody5.copyWith(
                                                                          color:
                                                                              Theme.of(context).primaryColor),
                                                                    )
                                                                  ],
                                                                ),
                                                                data.data[index]
                                                                            .tracking ==
                                                                        null
                                                                    ? Container()
                                                                    : Container(
                                                                        margin: EdgeInsets.only(
                                                                            top:
                                                                                margin8),
                                                                        child:
                                                                            CustomButton(
                                                                          onTap:
                                                                              () {
                                                                            showModalBottomSheet(
                                                                                context: context,
                                                                                shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10))),
                                                                                isScrollControlled: true,
                                                                                backgroundColor: Colors.white,
                                                                                constraints: BoxConstraints(
                                                                                  minHeight: MediaQuery.of(context).size.height * 0.8,
                                                                                  maxHeight: MediaQuery.of(context).size.height * 0.8,
                                                                                ),
                                                                                builder: (context) {
                                                                                  return OrderDeliveryBottomsheet(data: data.data[index].tracking!, model: model, destination: data.data[index].destinationAddress, origin: data.data[index].shippingAddress);
                                                                                });
                                                                          },
                                                                          title:
                                                                              'Lihat Detail Pengiriman',
                                                                        ),
                                                                      ),
                                                              ],
                                                            ))
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  );
                                                }),
                                              )
                                        // Column(
                                        //   children: List.generate(2, (index) {
                                        //     return Container(
                                        //       margin: EdgeInsets.only(bottom: margin16),
                                        //       child: Column(
                                        //         children: [
                                        //           Row(
                                        //             children: [
                                        //               Container(
                                        //                 width: 30,
                                        //                 height: 30,
                                        //                 decoration: const BoxDecoration(
                                        //                     shape: BoxShape.circle,
                                        //                     color: Colors.blue),
                                        //               ),
                                        //               SizedBox(
                                        //                 width: margin8,
                                        //               ),
                                        //               Text(
                                        //                 'Nama Penjual',
                                        //                 style: mainBodyFont(context,
                                        //                         type: FontBodyType.body4)
                                        //                     .copyWith(
                                        //                         fontWeight: FontWeight.bold),
                                        //               )
                                        //             ],
                                        //           ),
                                        //           Column(
                                        //             children: List.generate(2, (index) {
                                        //               return Container(
                                        //                 margin: EdgeInsets.only(top: margin8),
                                        //                 child: Row(
                                        //                   children: [
                                        //                     const SizedBox(
                                        //                       width: 38,
                                        //                     ),
                                        //                     Container(
                                        //                       width: 40,
                                        //                       height: 40,
                                        //                       decoration: BoxDecoration(
                                        //                           borderRadius:
                                        //                               BorderRadius.circular(
                                        //                                   10),
                                        //                           color: Colors.red),
                                        //                     ),
                                        //                     SizedBox(
                                        //                       width: margin8,
                                        //                     ),
                                        //                     Expanded(
                                        //                         child: Column(
                                        //                       crossAxisAlignment:
                                        //                           CrossAxisAlignment.start,
                                        //                       children: [
                                        //                         Text(
                                        //                           'Nama Produk',
                                        //                           style:
                                        //                               mainBodyFont(context),
                                        //                         ),
                                        //                         SizedBox(
                                        //                           height: margin4,
                                        //                         ),
                                        //                         Row(
                                        //                           mainAxisAlignment:
                                        //                               MainAxisAlignment
                                        //                                   .spaceBetween,
                                        //                           children: [
                                        //                             Text(
                                        //                               '1 x Rp10.000',
                                        //                               style: mainBodyFont(
                                        //                                   context,
                                        //                                   type: FontBodyType
                                        //                                       .body5,
                                        //                                   textOpacity: 0.54),
                                        //                             ),
                                        //                             Text(
                                        //                               'Rp10.000',
                                        //                               style: mainBody5.copyWith(
                                        //                                   color: Theme.of(
                                        //                                           context)
                                        //                                       .primaryColor),
                                        //                             )
                                        //                           ],
                                        //                         )
                                        //                       ],
                                        //                     ))
                                        //                   ],
                                        //                 ),
                                        //               );
                                        //             }),
                                        //           )
                                        //         ],
                                        //       ),
                                        //     );
                                        //   }),
                                        // ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    width: double.infinity,
                                    height: 1,
                                    color: Colors.black12,
                                  ),
                                  SizedBox(
                                    height: margin16,
                                  ),
                                  Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: margin16),
                                      child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Ringkasan Biaya',
                                              style: mainBodyFont(context,
                                                      type: FontBodyType.body3)
                                                  .copyWith(
                                                      fontWeight:
                                                          FontWeight.bold),
                                            ),
                                            SizedBox(
                                              height: margin16,
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  'Subtotal Pesanan',
                                                  style: mainBodyFont(context,
                                                      textOpacity: 0.54),
                                                ),
                                                Text(
                                                  moneyChanger(data.subtotal),
                                                  style: mainBodyFont(context,
                                                      textOpacity: 0.54),
                                                )
                                              ],
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  'Biaya Pengiriman',
                                                  style: mainBodyFont(context,
                                                      textOpacity: 0.54),
                                                ),
                                                Text(
                                                  moneyChanger(data.totalPrice -
                                                      data.subtotal -
                                                      data.serviceFee),
                                                  style: mainBodyFont(context,
                                                      textOpacity: 0.54),
                                                )
                                              ],
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  'Biaya Aplikasi',
                                                  style: mainBodyFont(context,
                                                      textOpacity: 0.54),
                                                ),
                                                Text(
                                                  moneyChanger(data.serviceFee),
                                                  style: mainBodyFont(context,
                                                      textOpacity: 0.54),
                                                )
                                              ],
                                            ),
                                            Container(
                                              margin: EdgeInsets.symmetric(
                                                  vertical: margin8),
                                              width: double.infinity,
                                              height: 1,
                                              color: isDarkTheme(context)
                                                  ? Colors.white12
                                                  : Colors.black12,
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  'Total',
                                                  style: mainBodyFont(context,
                                                      textOpacity: 0.54),
                                                ),
                                                Text(
                                                  moneyChanger(data.totalPrice),
                                                  style: mainBody4.copyWith(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Theme.of(context)
                                                          .primaryColor),
                                                )
                                              ],
                                            ),
                                          ])),
                                  SizedBox(
                                    height: margin32,
                                  )
                                ],
                              ),
                            )),
                            model.getButton(context, data)
                          ],
                        );
                      } else {
                        return FailedDataWidget(onRetry: () {
                          model.onLoadDetailOrder(context, id);
                        });
                      }
                    })),
          ],
        ),
      ));
    });
  }
}
