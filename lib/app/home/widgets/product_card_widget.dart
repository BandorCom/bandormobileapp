import 'package:bandar_motor/app/product/product_detail_page.dart';
import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/functions/currency_formater.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/models/product_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:flutter/material.dart';

class ProductCardWidget extends StatelessWidget {
  final ProductModel data;
  final Function? deleteAction;
  const ProductCardWidget({super.key, required this.data, this.deleteAction});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => ProductDetailPage(
                      id: data.slug,
                    )));
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.black26,
                      image: DecorationImage(
                          image: NetworkImage(
                            "$baseUrlStorage/${data.thumbnailUrl}",
                          ),
                          fit: BoxFit.cover)),
                ),
                // Positioned(
                //   top: 8,
                //   right: 8,
                //   child: Container(
                //     width: 30,
                //     height: 30,
                //     decoration: BoxDecoration(
                //         borderRadius: BorderRadius.circular(8),
                //         color: Colors.white),
                //     alignment: Alignment.center,
                //     child: const Icon(
                //       Icons.favorite,
                //       color: Colors.red,
                //       size: 20,
                //     ),
                //   ),
                // )
              ],
            ),
          ),
          SizedBox(
            height: margin8,
          ),
          Row(
            children: [
              Container(
                padding:
                    EdgeInsets.symmetric(vertical: margin4, horizontal: 12),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: data.condition == 'baru'
                        ? Colors.green
                        : Colors.orange),
                child: Text(
                  data.condition == 'baru'
                      ? Languages.of(context).newLabel
                      : Languages.of(context).usedLabel,
                  style: mainBody5.copyWith(color: Colors.white),
                ),
              ),
              SizedBox(
                width: margin4,
              ),
              Container(
                padding:
                    EdgeInsets.symmetric(vertical: margin4, horizontal: 12),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.green)),
                child: Text(
                  data.year,
                  style: mainBody5.copyWith(color: Colors.green),
                ),
              ),
            ],
          ),
          SizedBox(
            height: margin4,
          ),
          Text(
            data.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: mainBodyFont(context,
                    type: FontBodyType.body5, textOpacity: 0.54)
                .copyWith(fontSize: 12),
          ),
          Text(
            moneyChanger(data.price),
            style: mainBodyFont(context, type: FontBodyType.body4).copyWith(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          // const SizedBox(
          //   height: 6,
          // ),
          // Row(
          //   children: [
          //     Icon(
          //       Icons.location_on,
          //       color: isDarkTheme(context) ? Colors.white54 : Colors.black54,
          //       size: 16,
          //     ),
          //     const SizedBox(
          //       width: 2,
          //     ),
          //     Text(
          //       data.seller.cityCode ?? '-',
          //       style: mainBodyFont(context, type: FontBodyType.body5),
          //     ),
          //   ],
          // ),
          deleteAction == null
              ? Container()
              : GestureDetector(
                  onTap: () {
                    deleteAction!();
                  },
                  child: Container(
                    margin: EdgeInsets.only(top: margin8),
                    padding: EdgeInsets.symmetric(vertical: margin8),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.red)),
                    alignment: Alignment.center,
                    child: Text(
                      'Hapus',
                      style: mainBody5.copyWith(
                          fontWeight: FontWeight.bold, color: Colors.red),
                    ),
                  ),
                )
        ],
      ),
    );
  }
}
