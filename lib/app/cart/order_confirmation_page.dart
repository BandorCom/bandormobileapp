import 'package:bandar_motor/app/cart/order_confirmation_vm.dart';
import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/functions/currency_formater.dart';
import 'package:bandar_motor/shared/models/cart_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class OrderConfirmationPage extends StatelessWidget {
  final List<CartGroupingModel> data;
  const OrderConfirmationPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<OrderConfirmationVM>.reactive(viewModelBuilder: () {
      return OrderConfirmationVM();
    }, onViewModelReady: (model) {
      model.onInitData(data);
      model.onLoadDataRates(context, data);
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
                ],
              ),
            ),
            Expanded(
                child: ListView(
              padding: EdgeInsets.zero,
              children: [
                SizedBox(
                  height: margin16,
                ),
                Container(
                    padding: EdgeInsets.symmetric(horizontal: margin16),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Pengiriman',
                            style:
                                mainBodyFont(context, type: FontBodyType.body3)
                                    .copyWith(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(
                            height: margin16,
                          ),
                          Row(
                            children: [
                              Expanded(
                                  child: model.selectedAddress == null
                                      ? Text('Alamat pengiriman belum dipilih',
                                          style: mainBodyFont(context,
                                                  type: FontBodyType.body5,
                                                  textOpacity: 0.54)
                                              .copyWith(
                                            fontStyle: FontStyle.italic,
                                          ))
                                      : Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              model.selectedAddress!.name,
                                              style: mainBodyFont(context)
                                                  .copyWith(
                                                      fontWeight:
                                                          FontWeight.bold),
                                            ),
                                            Text(
                                              model.getParsingAddress(model
                                                  .selectedAddress!.address),
                                              style: mainBodyFont(context,
                                                  type: FontBodyType.body5,
                                                  textOpacity: 0.54),
                                            ),
                                          ],
                                        )),
                              SizedBox(
                                width: margin16,
                              ),
                              GestureDetector(
                                onTap: () {
                                  model.onPickAddress(context);
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: margin8, horizontal: margin16),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: model.selectedAddress == null
                                          ? Theme.of(context).primaryColor
                                          : Colors.orange),
                                  child: Text(
                                    model.selectedAddress == null
                                        ? 'Pilih Alamat'
                                        : 'Ganti Alamat',
                                    style:
                                        mainBody5.copyWith(color: Colors.white),
                                  ),
                                ),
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
                  padding: EdgeInsets.symmetric(horizontal: margin16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Produk Pesanan',
                        style: mainBodyFont(context, type: FontBodyType.body3)
                            .copyWith(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(
                        height: margin16,
                      ),
                      Column(
                        children: List.generate(data.length, (index) {
                          return Container(
                            margin: EdgeInsets.only(bottom: margin16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  data[index].user.name,
                                  style: mainBodyFont(context,
                                          type: FontBodyType.body4)
                                      .copyWith(fontWeight: FontWeight.bold),
                                ),
                                Column(
                                  children: List.generate(
                                      data[index].data.length, (index2) {
                                    CartModel dataCart =
                                        data[index].data[index2];
                                    return Container(
                                      margin: EdgeInsets.only(top: margin8),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            width: 40,
                                            height: 40,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                image: DecorationImage(
                                                    fit: BoxFit.cover,
                                                    image: NetworkImage(
                                                        "$baseUrlStorage/${dataCart.data.thumbnailUrl}"))),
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
                                                dataCart.data.name,
                                                style: mainBodyFont(context),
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
                                                    '${dataCart.qty} x ${moneyChanger(dataCart.data.price)}',
                                                    style: mainBodyFont(context,
                                                        type:
                                                            FontBodyType.body5,
                                                        textOpacity: 0.54),
                                                  ),
                                                  Text(
                                                    moneyChanger(
                                                        dataCart.data.price *
                                                            dataCart.qty),
                                                    style: mainBody5.copyWith(
                                                        color: Theme.of(context)
                                                            .primaryColor),
                                                  )
                                                ],
                                              ),
                                              model.selectedAddress == null
                                                  ? Container()
                                                  : GestureDetector(
                                                      onTap: () {
                                                        model
                                                            .onPickDeliveryMethod(
                                                                context,
                                                                index,
                                                                index2);
                                                      },
                                                      child: Container(
                                                        margin: EdgeInsets.only(
                                                            top: margin16),
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                vertical:
                                                                    margin8,
                                                                horizontal:
                                                                    margin24 /
                                                                        2),
                                                        decoration:
                                                            BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            10),
                                                                color: dataCart
                                                                            .courierModel !=
                                                                        null
                                                                    ? Theme.of(
                                                                            context)
                                                                        .primaryColor
                                                                    : Colors
                                                                        .transparent,
                                                                border: Border.all(
                                                                    color: dataCart.courierModel != null
                                                                        ? Theme.of(context).primaryColor
                                                                        : isDarkTheme(context)
                                                                            ? Colors.white12
                                                                            : Colors.black12)),
                                                        child: Row(
                                                          children: [
                                                            Icon(
                                                              Icons.motorcycle,
                                                              color: dataCart
                                                                          .courierModel !=
                                                                      null
                                                                  ? Colors.white
                                                                  : isDarkTheme(
                                                                          context)
                                                                      ? Colors
                                                                          .white54
                                                                      : Colors
                                                                          .black54,
                                                            ),
                                                            SizedBox(
                                                              width: margin16,
                                                            ),
                                                            Expanded(
                                                                child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Text(
                                                                  'Metode Pengiriman',
                                                                  style: dataCart
                                                                              .courierModel !=
                                                                          null
                                                                      ? mainBody5.copyWith(
                                                                          color: Colors
                                                                              .white,
                                                                          fontWeight: FontWeight
                                                                              .bold)
                                                                      : mainBodyFont(
                                                                              context,
                                                                              type: FontBodyType.body5)
                                                                          .copyWith(fontWeight: FontWeight.bold),
                                                                ),
                                                                SizedBox(
                                                                  height:
                                                                      margin4,
                                                                ),
                                                                dataCart.courierModel !=
                                                                        null
                                                                    ? Column(
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: [
                                                                          Text(
                                                                            '${dataCart.courierModel!.courierName} ${dataCart.courierModel!.serviceName} (${moneyChanger(dataCart.courierModel!.price)})',
                                                                            style:
                                                                                mainBodyFont(
                                                                              context,
                                                                              type: FontBodyType.body5,
                                                                            ).copyWith(color: Colors.white),
                                                                          ),
                                                                          Text(
                                                                            'Estimasi ${dataCart.courierModel!.shipmentDuration} ${dataCart.courierModel!.shipmentDurationUnit}',
                                                                            style:
                                                                                mainBodyFont(context, type: FontBodyType.body5, textOpacity: 0.54).copyWith(color: Colors.white54),
                                                                          )
                                                                        ],
                                                                      )
                                                                    : Text(
                                                                        'Mohon Pilih metode pengiriman',
                                                                        style: mainBodyFont(context,
                                                                                type: FontBodyType.body5,
                                                                                textOpacity: 0.54)
                                                                            .copyWith(fontStyle: FontStyle.italic),
                                                                      )
                                                              ],
                                                            )),
                                                            SizedBox(
                                                              width: margin16,
                                                            ),
                                                            Icon(
                                                              Icons
                                                                  .arrow_forward_ios_rounded,
                                                              size: 14,
                                                              color: dataCart
                                                                          .courierModel !=
                                                                      null
                                                                  ? Colors
                                                                      .white54
                                                                  : isDarkTheme(
                                                                          context)
                                                                      ? Colors
                                                                          .white54
                                                                      : Colors
                                                                          .black54,
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    )
                                            ],
                                          ))
                                        ],
                                      ),
                                    );
                                  }),
                                )
                              ],
                            ),
                          );
                        }),
                      ),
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
                    padding: EdgeInsets.symmetric(horizontal: margin16),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Ringkasan Biaya',
                            style:
                                mainBodyFont(context, type: FontBodyType.body3)
                                    .copyWith(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(
                            height: margin16,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Subtotal Pesanan',
                                style: mainBodyFont(context, textOpacity: 0.54),
                              ),
                              Text(
                                moneyChanger(model.getSubtotal(data)),
                                style: mainBodyFont(context, textOpacity: 0.54),
                              )
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Pajak',
                                style: mainBodyFont(context, textOpacity: 0.54),
                              ),
                              Text(
                                moneyChanger(model.getSubtotal(data) * 0.11),
                                style: mainBodyFont(context, textOpacity: 0.54),
                              )
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Biaya Pengiriman',
                                style: mainBodyFont(context, textOpacity: 0.54),
                              ),
                              Text(
                                moneyChanger(model.getDeliverFee(data)),
                                style: mainBodyFont(context, textOpacity: 0.54),
                              )
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Biaya Aplikasi',
                                style: mainBodyFont(context, textOpacity: 0.54),
                              ),
                              Text(
                                moneyChanger(model.getSubtotal(data) * 0.05),
                                style: mainBodyFont(context, textOpacity: 0.54),
                              )
                            ],
                          ),
                          Container(
                            margin: EdgeInsets.symmetric(vertical: margin8),
                            width: double.infinity,
                            height: 1,
                            color: isDarkTheme(context)
                                ? Colors.white12
                                : Colors.black12,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Total',
                                style: mainBodyFont(context, textOpacity: 0.54),
                              ),
                              Text(
                                moneyChanger(model.getTotal(data)),
                                style: mainBody4.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(context).primaryColor),
                              )
                            ],
                          ),
                        ])),
                SizedBox(
                  height: margin32,
                )
              ],
            )),
            Container(
              padding: EdgeInsets.all(margin16),
              decoration: BoxDecoration(
                  border: Border(
                      top: BorderSide(
                          color: isDarkTheme(context)
                              ? Colors.white12
                              : Colors.black12))),
              child: Row(
                children: [
                  Expanded(
                      child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total',
                        style: mainBodyFont(context,
                            type: FontBodyType.body5, textOpacity: 0.54),
                      ),
                      Text(
                        moneyChanger(model.getTotal(data)),
                        style: mainBodyFont(context)
                            .copyWith(fontWeight: FontWeight.bold),
                      )
                    ],
                  )),
                  GestureDetector(
                    onTap: () {
                      model.onSubmit(context, data);
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          vertical: margin24 / 2, horizontal: margin24),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Theme.of(context).primaryColor),
                      child: Text(
                        'Lakukan Pemesanan',
                        style: mainBody5.copyWith(
                            fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ));
    });
  }
}
