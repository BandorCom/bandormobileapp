import 'package:bandar_motor/shared/models/color_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:flutter/material.dart';

class ProductColorPickerWidget extends StatelessWidget {
  final List<ColorModel> data;
  final String title;
  const ProductColorPickerWidget(
      {super.key, required this.data, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: Column(
        children: [
          Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                  horizontal: margin16, vertical: margin24 / 2),
              decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.4),
                      blurRadius: 8,
                      offset: const Offset(1, -1), // Shadow position
                    ),
                  ],
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10)),
                  color: isDarkTheme(context) ? Colors.black87 : Colors.white),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(title,
                      style: mainBodyFont(context, type: FontBodyType.body3)
                          .copyWith(fontSize: 14, fontWeight: FontWeight.bold)),
                  GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Icon(Icons.close,
                          color: isDarkTheme(context)
                              ? Colors.white
                              : Colors.black87))
                ],
              )),
          Expanded(
            child: Container(
              color: isDarkTheme(context) ? Colors.black87 : Colors.white,
              child: ListView(
                children: List.generate(data.length, (index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.pop(context, data[index]);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 16),
                      decoration: BoxDecoration(
                          border: Border(
                              bottom: BorderSide(
                                  color: isDarkTheme(context)
                                      ? Colors.white12
                                      : Colors.black12))),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                                border: Border.all(
                                    color: isDarkTheme(context)
                                        ? Colors.white12
                                        : Colors.black12),
                                borderRadius: BorderRadius.circular(8),
                                color: Color(int.parse(
                                    '0xff${data[index].colorCode.substring(1)}'))),
                          ),
                          SizedBox(
                            width: margin8,
                          ),
                          Expanded(
                            child: Text(
                              data[index].name,
                              style: mainBodyFont(context,
                                      type: FontBodyType.body3)
                                  .copyWith(fontSize: 14),
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
