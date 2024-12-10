import 'dart:developer';

import 'package:bandar_motor/app/profile/ads_product_select_page.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class AdsOptionPage extends StatelessWidget {
  const AdsOptionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StatusbarWidget(
        child: Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: margin16 + MediaQuery.of(context).padding.top,
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: margin16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.arrow_back,
                  color: isDarkTheme(context) ? Colors.white : Colors.black87,
                ),
                SizedBox(
                  height: margin16,
                ),
                Text(
                  'Iklan',
                  style: mainBodyFont(context, type: FontBodyType.body2)
                      .copyWith(fontWeight: FontWeight.bold),
                ),
                Text(
                  'Silahkan pilih paket untuk meningkatkan\nPenjualan produk Anda',
                  style: mainBodyFont(context, type: FontBodyType.body5),
                )
              ],
            ),
          ),
          SizedBox(
            height: margin32,
          ),
          Expanded(
              child: CarouselSlider(
            items: List.generate(3, (index) {
              return Container(
                margin: EdgeInsets.only(left: margin16),
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                    border: Border.all(
                        color: isDarkTheme(context)
                            ? Colors.white24
                            : Colors.black26),
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.transparent),
                padding: EdgeInsets.all(margin16),
                child: Column(
                  children: [
                    Text(
                      'Paket ${index + 1}',
                      style: mainBodyFont(context, type: FontBodyType.body2)
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(
                      height: margin16,
                    ),
                    Text(
                      'Rp100.000',
                      style: mainBody1.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor),
                    ),
                    SizedBox(
                      height: margin16,
                    ),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(margin16),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color:
                              Theme.of(context).primaryColor.withOpacity(0.2)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Durasi Iklan',
                            style: mainBody5.copyWith(
                                color: Theme.of(context).primaryColor),
                          ),
                          Text(
                            '7 Hari',
                            style: mainBody5.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).primaryColor),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: margin16,
                    ),
                    Column(
                      children: List.generate(3, (index) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 2),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.check_circle,
                                color: Colors.green,
                                size: 20,
                              ),
                              SizedBox(
                                width: margin4,
                              ),
                              Expanded(
                                  child: Text(
                                'Fitur x',
                                style: mainBodyFont(context,
                                    type: FontBodyType.body5),
                              ))
                            ],
                          ),
                        );
                      }),
                    ),
                    Column(
                      children: List.generate(2, (index) {
                        return Container(
                            margin: const EdgeInsets.only(bottom: 2),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.check_circle,
                                  color: Colors.grey,
                                  size: 20,
                                ),
                                SizedBox(
                                  width: margin4,
                                ),
                                Expanded(
                                    child: Text(
                                  'Fitur x',
                                  style: mainBodyFont(context,
                                          type: FontBodyType.body5)
                                      .copyWith(
                                          color: Colors.grey,
                                          decoration:
                                              TextDecoration.lineThrough),
                                ))
                              ],
                            ));
                      }),
                    )
                  ],
                ),
              );
            }),
            options: CarouselOptions(
                height: double.infinity,
                viewportFraction: 0.8,
                onPageChanged: (val1, val2) {
                  log('heheee');
                }),
          )),
          SizedBox(
            height: margin16,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (index) {
              return Container(
                width: 12,
                height: 12,
                margin: EdgeInsets.only(left: index == 0 ? 0 : margin4),
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: index == 0
                        ? Theme.of(context).primaryColor
                        : Colors.grey),
              );
            }),
          ),
          SizedBox(
            height: margin32,
          ),
          Container(
            padding: EdgeInsets.all(margin16),
            child: CustomButton(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const AdsProductSelectPage()));
              },
              title: 'Lanjutkan',
            ),
          )
        ],
      ),
    ));
  }
}
