import 'package:bandar_motor/app/product/product_detail_page.dart';
import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/functions/currency_formater.dart';
import 'package:bandar_motor/shared/models/product_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:flutter/material.dart';

class ProductCarouselWidget extends StatelessWidget {
  final ProductModel data;
  const ProductCarouselWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => ProductDetailPage(id: data.slug)));
      },
      child: Stack(
        children: [
          Container(
            margin: const EdgeInsets.only(left: 8),
            height: 150,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.black12,
                image: DecorationImage(
                    fit: BoxFit.cover,
                    image:
                        NetworkImage('$baseUrlStorage/${data.thumbnailUrl}'))),
          ),
          Positioned(
              bottom: 0,
              left: 8,
              right: 0,
              child: Container(
                height: 150,
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(8),
                        bottomRight: Radius.circular(8)),
                    gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          Colors.black87,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter)),
              )),
          Positioned(
            bottom: margin16,
            right: margin16,
            child: Row(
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
                    data.condition == 'baru' ? 'Baru' : 'Bekas',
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
          ),
          Positioned(
              bottom: margin16,
              left: margin16,
              right: margin16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: mainBody5.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    moneyChanger(data.price),
                    style: mainBody4.copyWith(
                        fontWeight: FontWeight.w800, color: Colors.white),
                  ),
                  // SizedBox(
                  //   height: margin4,
                  // ),
                  // Row(
                  //   children: [
                  //     const Icon(
                  //       Icons.location_on,
                  //       color: Colors.white,
                  //       size: 15,
                  //     ),
                  //     const SizedBox(
                  //       width: 2,
                  //     ),
                  //     Expanded(
                  //         child: Text(
                  //       data.seller.cityCode ?? '-',
                  //       style: mainBody5.copyWith(color: Colors.white),
                  //     ))
                  //   ],
                  // )
                ],
              ))
        ],
      ),
    );
  }
}
