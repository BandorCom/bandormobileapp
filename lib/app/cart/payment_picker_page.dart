import 'package:bandar_motor/app/cart/order_confirmation_vm.dart';
import 'package:bandar_motor/shared/functions/currency_formater.dart';
import 'package:bandar_motor/shared/models/cart_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';

class PaymentPickerPage extends StatefulWidget {
  final OrderConfirmationVM model;
  final List<CartGroupingModel> dataCart;
  const PaymentPickerPage(
      {super.key, required this.model, required this.dataCart});

  @override
  State<PaymentPickerPage> createState() => _PaymentPickerPageState();
}

class _PaymentPickerPageState extends State<PaymentPickerPage> {
  List<Map<String, dynamic>> dataPaymentMethod = [
    {
      'title': 'Uang Elektronik',
      'data': [
        {
          'title': 'Shopee Pay',
          'type': 'shopeepay',
          'method': 'shopeepay',
          'asset': 'assets/shopee.png'
        },
        {
          'title': 'Gopay',
          'type': 'gopay',
          'method': 'gopay',
          'asset': 'assets/gopay.png'
        },
      ],
    },
    {
      'title': 'Transfer Bank',
      'data': [
        {
          'title': 'BNI',
          'type': 'bank_transfer',
          'method': 'bni',
          'asset': 'assets/bni.png'
        },
        {
          'title': 'BRI',
          'type': 'bank_transfer',
          'method': 'bri',
          'asset': 'assets/bri.png'
        },
        {
          'title': 'BCA',
          'type': 'bank_transfer',
          'method': 'bca',
          'asset': 'assets/bca.jpg'
        },
      ],
    },
    {
      'title': 'Virtual Account',
      'data': [
        {
          'title': 'Mandiri VA',
          'type': 'echannel',
          'method': 'echannel',
          'asset': 'assets/mandiri.png'
        },
      ]
    },
    {
      'title': 'Minimarket',
      'data': [
        {
          'title': 'Alfamart',
          'type': 'cstore',
          'method': 'cstore',
          'asset': 'assets/mandiri.png'
        },
      ]
    }
  ];

  Map<String, dynamic>? selectedMethod;

  @override
  Widget build(BuildContext context) {
    return StatusbarWidget(
        child: Scaffold(
            body: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: margin24 + MediaQuery.of(context).padding.top,
        ),
        Container(
          alignment: Alignment.centerLeft,
          margin: EdgeInsets.symmetric(horizontal: margin16),
          child: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(
              Icons.arrow_back,
              color: isDarkTheme(context) ? Colors.white : Colors.black87,
            ),
          ),
        ),
        SizedBox(
          height: margin8,
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: margin16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pembayaran',
                style: mainBodyFont(context, type: FontBodyType.body1)
                    .copyWith(fontWeight: FontWeight.bold),
              ),
              Text(
                'Silahkan memilih metode pembayaran transaksi Anda',
                style: mainBodyFont(context,
                    type: FontBodyType.body5, textOpacity: 0.54),
              ),
            ],
          ),
        ),
        SizedBox(
          height: margin8,
        ),
        Expanded(
            child: ListView(
                padding: EdgeInsets.symmetric(horizontal: margin16),
                children: List.generate(dataPaymentMethod.length, (index) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: index == 0 ? margin24 : 0,
                      ),
                      Text(
                        dataPaymentMethod[index]['title'],
                        style: mainBodyFont(context)
                            .copyWith(fontWeight: FontWeight.bold),
                      ),
                      Column(
                        children: List.generate(
                            dataPaymentMethod[index]['data'].length, (index2) {
                          Map<String, dynamic> dataPayment =
                              dataPaymentMethod[index]['data'][index2];

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedMethod = dataPayment;
                              });
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                vertical: margin16,
                              ),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                          color: index2 ==
                                                  dataPaymentMethod[index]
                                                              ['data']
                                                          .length -
                                                      1
                                              ? Colors.transparent
                                              : Colors.black12))),
                              child: Row(
                                children: [
                                  Container(
                                    width: 60,
                                    height: 40,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8)),
                                    alignment: Alignment.center,
                                    child: SizedBox(
                                      height: 30,
                                      child: Image.asset(dataPayment['asset']),
                                    ),
                                  ),
                                  SizedBox(
                                    width: margin16,
                                  ),
                                  Expanded(
                                    child: Text(
                                      dataPayment['title'],
                                      style: mainBodyFont(context,
                                          type: FontBodyType.body4),
                                    ),
                                  ),
                                  SizedBox(
                                    width: margin8,
                                  ),
                                  selectedMethod != null
                                      ? selectedMethod!['method'] ==
                                              dataPayment['method']
                                          ? Container(
                                              width: 20,
                                              height: 20,
                                              decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  border: Border.all(
                                                      color: Theme.of(context)
                                                          .primaryColor,
                                                      width: 2)),
                                              alignment: Alignment.center,
                                              child: Container(
                                                width: 12,
                                                height: 12,
                                                decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: Theme.of(context)
                                                        .primaryColor),
                                              ),
                                            )
                                          : Container(
                                              width: 20,
                                              height: 20,
                                              decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  border: Border.all(
                                                      color: Colors.black26,
                                                      width: 2)),
                                            )
                                      : Container(
                                          width: 20,
                                          height: 20,
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                  color: Colors.black26,
                                                  width: 2)),
                                        )
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                      SizedBox(
                        height: margin24 / 2,
                      )
                    ],
                  );
                }))),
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
                    moneyChanger(widget.model.getTotal(widget.dataCart)),
                    style: mainBodyFont(context)
                        .copyWith(fontWeight: FontWeight.bold),
                  )
                ],
              )),
              GestureDetector(
                onTap: () {
                  if (selectedMethod != null) {
                    widget.model
                        .onDoOrder(context, widget.dataCart, selectedMethod!);
                  }
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                      vertical: margin24 / 2, horizontal: margin24),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: selectedMethod == null
                          ? Colors.grey
                          : Theme.of(context).primaryColor),
                  child: Text(
                    'Lakukan Pembayaran',
                    style: mainBody5.copyWith(
                        fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              )
            ],
          ),
        )
      ],
    )));
  }
}
