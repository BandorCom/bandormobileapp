import 'package:bandar_motor/app/order/order_detail_vm.dart';
import 'package:bandar_motor/shared/functions/date_helper.dart';
import 'package:bandar_motor/shared/models/address_model.dart';
import 'package:bandar_motor/shared/models/order_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:bandar_motor/shared/widgets/split_row.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class OrderDeliveryBottomsheet extends StatelessWidget {
  final TrackingModel data;
  final AddressModel? destination;
  final AddressModel? origin;
  final OrderDetailVM model;
  const OrderDeliveryBottomsheet(
      {super.key,
      required this.data,
      required this.model,
      required this.destination,
      required this.origin});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(margin16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Detail Pengiriman',
                style: mainBody3.copyWith(fontWeight: FontWeight.bold),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Icon(
                  Icons.close,
                  color: Colors.black54,
                ),
              )
            ],
          ),
        ),
        Expanded(
            child: ListView(
          padding: EdgeInsets.symmetric(horizontal: margin16),
          children: [
            SplitRow(
                data: origin == null
                    ? '-'
                    : model.getFinalAddress(origin!.address),
                title: 'Alamat Asal'),
            SizedBox(
              height: margin8,
            ),
            SplitRow(
                data: destination == null
                    ? '-'
                    : model.getFinalAddress(destination!.address),
                title: 'Alamat Tujuan'),
            SizedBox(
              height: margin8,
            ),
            SplitRow(
                data: data.trackingData['company'] == null
                    ? '-'
                    : data.trackingData['company'].toString().toUpperCase(),
                title: 'Jasa Pengirim'),
            SizedBox(
              height: margin16,
            ),
            Text(
              'Tracking Pengiriman',
              style: mainBody4.copyWith(fontWeight: FontWeight.bold),
            ),
            data.history.isEmpty
                ? Container(
                    margin: EdgeInsets.only(top: margin8),
                    alignment: Alignment.center,
                    child: Text(
                      'Data tidak ditemukan',
                      style: mainBody4,
                    ),
                  )
                : Container(
                    margin: EdgeInsets.only(top: margin24 / 2),
                    child: Column(
                      children: List.generate(data.history.length, (index) {
                        var dataTracking =
                            data.history.reversed.toList()[index];
                        return IntrinsicHeight(
                          child: Row(
                            children: [
                              SizedBox(
                                height: double.infinity,
                                child: Column(
                                  children: [
                                    Container(
                                      height: margin16,
                                      width: 1,
                                      color: index == 0
                                          ? Colors.transparent
                                          : index == 1
                                              ? Theme.of(context).primaryColor
                                              : Colors.black12,
                                    ),
                                    Container(
                                      width: 16,
                                      height: 16,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: index == 0
                                              ? Theme.of(context).primaryColor
                                              : Colors.black12),
                                    ),
                                    Expanded(
                                        child: Container(
                                      height: double.infinity,
                                      width: 1,
                                      color: index == data.history.length - 1
                                          ? Colors.transparent
                                          : index == 0
                                              ? Theme.of(context).primaryColor
                                              : Colors.black12,
                                    ))
                                  ],
                                ),
                              ),
                              SizedBox(
                                width: margin24 / 2,
                              ),
                              Expanded(
                                  child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${dateToReadable(dataTracking['updated_at'].toString().substring(0, 10))} ${dataTracking['updated_at'].toString().substring(11, 19)}",
                                    style: mainBody5.copyWith(
                                        color: Colors.black54),
                                  ),
                                  SizedBox(
                                    height: margin4,
                                  ),
                                  Text(
                                    dataTracking['status'] == null
                                        ? '-'
                                        : dataTracking['status']
                                            .toString()
                                            .toUpperCase(),
                                    style: mainBody5.copyWith(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(
                                    height: margin4,
                                  ),
                                  Text(
                                    dataTracking['note'] ?? '-',
                                    style: mainBody5.copyWith(),
                                  ),
                                  SizedBox(
                                    height: margin16,
                                  ),
                                ],
                              ))
                            ],
                          ),
                        );
                      }),
                    ),
                  )
          ],
        )),
        data.trackingData['link'] == null
            ? Container()
            : Container(
                padding: EdgeInsets.all(margin16),
                child: CustomButton(
                  onTap: () {
                    launchUrl(Uri.parse(data.trackingData['link']));
                  },
                  title: 'Link Tracking Pengiriman',
                ),
              )
      ],
    );
  }
}
