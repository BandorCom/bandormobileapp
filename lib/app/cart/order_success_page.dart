import 'package:bandar_motor/shared/functions/currency_formater.dart';
import 'package:bandar_motor/shared/functions/date_helper.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/models/payment_instruction_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

class OrderSuccessPage extends StatelessWidget {
  final PaymentInstructionModel data;
  const OrderSuccessPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return StatusbarWidget(
        child: Scaffold(
            body: Column(children: [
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
                color: isDarkTheme(context) ? Colors.white : Colors.black87,
              ),
            ),
            SizedBox(
              width: margin8,
            ),
            Expanded(
                child: Text(
              'Lakukan Pembayaran',
              style: mainBodyFont(context, type: FontBodyType.body3)
                  .copyWith(fontWeight: FontWeight.bold),
            ))
          ],
        ),
      ),
      SizedBox(
        height: margin16,
      ),
      Expanded(
          child: Container(
        margin: EdgeInsets.symmetric(horizontal: margin16),
        child: Center(
          child: Card(
            color: isDarkTheme(context) ? Colors.grey : Colors.white,
            elevation: 4,
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: margin16),
              shrinkWrap: true,
              children: [
                SizedBox(
                  height: margin24,
                ),
                Center(
                  child: Text(
                    'Lakukan Pembayaran',
                    style: mainBodyFont(context, type: FontBodyType.body3)
                        .copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                Center(
                  child: Text(
                    'Silahkan selesaikan pembayaran pesanan Anda\nsebelum',
                    textAlign: TextAlign.center,
                    style: mainBodyFont(context,
                        type: FontBodyType.body5, textOpacity: 0.54),
                  ),
                ),
                SizedBox(
                  height: margin16,
                ),
                Center(
                  child: Text(
                    '${dateToReadable(data.expiryTime.substring(0, 10))} ${data.expiryTime.substring(11, 19)}',
                    style: mainBodyFont(context, type: FontBodyType.body1)
                        .copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).primaryColor),
                  ),
                ),
                SizedBox(
                  height: margin24 / 2,
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: margin8),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Theme.of(context).primaryColor.withOpacity(1)),
                  child: Column(
                    children: [
                      Text(
                        'Total Tagihan',
                        style: mainBody5.copyWith(color: Colors.white),
                      ),
                      Text(
                        moneyChanger(
                          data.grossAmount,
                        ),
                        style: mainBody1.copyWith(
                            fontWeight: FontWeight.bold, color: Colors.white),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: margin16,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Metode Pembayaran',
                      style: mainBodyFont(context,
                          type: FontBodyType.body5, textOpacity: 0.54),
                    ),
                    Text(
                      data.paymentType.toUpperCase().replaceAll('_', ' '),
                      style: mainBodyFont(
                        context,
                        type: FontBodyType.body5,
                      ),
                    ),
                  ],
                ),
                data.paymentType == 'bank_transfer'
                    ? Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Tipe Pembayaran',
                                style: mainBodyFont(context,
                                    type: FontBodyType.body5,
                                    textOpacity: 0.54),
                              ),
                              Text(
                                data.paymentDetail!['bank']['bank']
                                    .toString()
                                    .toUpperCase(),
                                style: mainBodyFont(
                                  context,
                                  type: FontBodyType.body5,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: margin16,
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                                vertical: margin24 / 2, horizontal: margin16),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Theme.of(context)
                                    .primaryColor
                                    .withOpacity(0.3)),
                            child: Row(
                              children: [
                                Expanded(
                                    child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'VA Number',
                                      style: mainBody5.copyWith(
                                          color:
                                              Theme.of(context).primaryColor),
                                    ),
                                    Text(
                                      data.paymentDetail!['bank']['va_number']
                                          .toString(),
                                      style: mainBody3.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color:
                                              Theme.of(context).primaryColor),
                                    ),
                                  ],
                                )),
                                SizedBox(
                                  width: margin8,
                                ),
                                GestureDetector(
                                  onTap: () async {
                                    await Clipboard.setData(ClipboardData(
                                        text: data.paymentDetail!['bank']
                                            ['va_number']));
                                    if (context.mounted) {
                                      showSnackbar(context,
                                          title: 'Salin VA',
                                          message: 'Berhasil salin VA',
                                          customColor: Colors.green);
                                    }
                                  },
                                  child: Icon(
                                    Icons.copy,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                )
                              ],
                            ),
                          )
                        ],
                      )
                    : data.paymentType == 'echannel'
                        ? Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Tipe Pembayaran',
                                    style: mainBodyFont(context,
                                        type: FontBodyType.body5,
                                        textOpacity: 0.54),
                                  ),
                                  Text(
                                    'Mandiri VA',
                                    style: mainBodyFont(
                                      context,
                                      type: FontBodyType.body5,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: margin16,
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: margin24 / 2,
                                    horizontal: margin16),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: Theme.of(context)
                                        .primaryColor
                                        .withOpacity(0.3)),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                            child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Biller Code',
                                              style: mainBody5.copyWith(
                                                  color: Theme.of(context)
                                                      .primaryColor),
                                            ),
                                            Text(
                                              data.paymentDetail!['mandiri']
                                                      ['biller_code']
                                                  .toString(),
                                              style: mainBody3.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                  color: Theme.of(context)
                                                      .primaryColor),
                                            ),
                                          ],
                                        )),
                                        SizedBox(
                                          width: margin8,
                                        ),
                                        GestureDetector(
                                          onTap: () async {
                                            await Clipboard.setData(
                                                ClipboardData(
                                                    text: data.paymentDetail![
                                                            'mandiri']
                                                        ['biller_code']));
                                            if (context.mounted) {
                                              showSnackbar(context,
                                                  title: 'Salin',
                                                  message:
                                                      'Berhasil salin biller code',
                                                  customColor: Colors.green);
                                            }
                                          },
                                          child: Icon(
                                            Icons.copy,
                                            color:
                                                Theme.of(context).primaryColor,
                                          ),
                                        )
                                      ],
                                    ),
                                    Container(
                                      margin: EdgeInsets.symmetric(
                                          vertical: margin8),
                                      width: double.infinity,
                                      height: 1,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                    Row(
                                      children: [
                                        Expanded(
                                            child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Bill Key',
                                              style: mainBody5.copyWith(
                                                  color: Theme.of(context)
                                                      .primaryColor),
                                            ),
                                            Text(
                                              data.paymentDetail!['mandiri']
                                                      ['bill_key']
                                                  .toString(),
                                              style: mainBody3.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                  color: Theme.of(context)
                                                      .primaryColor),
                                            ),
                                          ],
                                        )),
                                        SizedBox(
                                          width: margin8,
                                        ),
                                        GestureDetector(
                                          onTap: () async {
                                            await Clipboard.setData(
                                                ClipboardData(
                                                    text: data.paymentDetail![
                                                            'mandiri']
                                                        ['bill_key']));
                                            if (context.mounted) {
                                              showSnackbar(context,
                                                  title: 'Salin',
                                                  message:
                                                      'Berhasil salin bill key',
                                                  customColor: Colors.green);
                                            }
                                          },
                                          child: Icon(
                                            Icons.copy,
                                            color:
                                                Theme.of(context).primaryColor,
                                          ),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              )
                            ],
                          )
                        : data.paymentType == 'cstore'
                            ? Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Outlet',
                                        style: mainBodyFont(context,
                                            type: FontBodyType.body5,
                                            textOpacity: 0.54),
                                      ),
                                      Text(
                                        data.paymentDetail!['counter']['store']
                                            .toString()
                                            .toUpperCase(),
                                        style: mainBodyFont(
                                          context,
                                          type: FontBodyType.body5,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: margin16,
                                  ),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        vertical: margin24 / 2,
                                        horizontal: margin16),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        color: Theme.of(context)
                                            .primaryColor
                                            .withOpacity(0.3)),
                                    child: Row(
                                      children: [
                                        Expanded(
                                            child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Kode Pembayaran',
                                              style: mainBody5.copyWith(
                                                  color: Theme.of(context)
                                                      .primaryColor),
                                            ),
                                            Text(
                                              data.paymentDetail!['counter']
                                                      ['payment_code']
                                                  .toString(),
                                              style: mainBody3.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                  color: Theme.of(context)
                                                      .primaryColor),
                                            ),
                                          ],
                                        )),
                                        SizedBox(
                                          width: margin8,
                                        ),
                                        GestureDetector(
                                          onTap: () async {
                                            await Clipboard.setData(
                                                ClipboardData(
                                                    text: data.paymentDetail![
                                                            'counter']
                                                        ['payment_code']));
                                            if (context.mounted) {
                                              showSnackbar(context,
                                                  title:
                                                      'Salin Kode Pembayaran',
                                                  message:
                                                      'Berhasil salin Kode pembayaran',
                                                  customColor: Colors.green);
                                            }
                                          },
                                          child: Icon(
                                            Icons.copy,
                                            color:
                                                Theme.of(context).primaryColor,
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              )
                            : Container(),
                data.paymentType == 'shopeepay' || data.paymentType == 'gopay'
                    ? GestureDetector(
                        onTap: () {
                          for (var i = 0;
                              i < data.paymentDetail!['qr_code'].length;
                              i++) {
                            if (data.paymentDetail!['qr_code'][i]['name'] ==
                                'deeplink-redirect') {
                              launchUrl(Uri.parse(
                                  data.paymentDetail!['qr_code'][i]['url']));
                            }
                          }
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: margin24),
                          padding: EdgeInsets.symmetric(vertical: margin24 / 2),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                  color: Theme.of(context).primaryColor)),
                          alignment: Alignment.center,
                          child: Text(
                            'Bayar',
                            style: mainBody4.copyWith(
                                color: Theme.of(context).primaryColor,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      )
                    : Container(),
                SizedBox(
                  height: margin24,
                )
              ],
            ),
          ),
        ),
      )),
      SizedBox(
        height: margin16,
      )
    ])));
  }
}
