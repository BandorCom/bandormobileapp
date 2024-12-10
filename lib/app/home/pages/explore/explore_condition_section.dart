import 'package:bandar_motor/app/home/pages/search_result_page.dart';
import 'package:bandar_motor/app/home/viewmodel/beranda_vm.dart';
import 'package:bandar_motor/app/product/product_filter_model.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:flutter/material.dart';

class ExploreConditionSection extends StatelessWidget {
  const ExploreConditionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: margin8),
      children: [
        SizedBox(
          height: margin8,
        ),
        GestureDetector(
          onTap: () {
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (_) => SearchResultPage(
                          type: CategoryTypeEnum.bike,
                          currentFilter: ProductFilterModel(condition: 'baru'),
                        )));
          },
          child: Container(
            padding: EdgeInsets.all(margin16),
            margin: EdgeInsets.only(bottom: margin16),
            decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                    color: isDarkTheme(context)
                        ? Colors.white54
                        : Colors.black54)),
            child: Row(
              children: [
                Expanded(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      Languages.of(context).newLabel,
                      style: mainBodyFont(context, type: FontBodyType.body4)
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                  ],
                )),
                SizedBox(
                  width: margin16,
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: isDarkTheme(context) ? Colors.white30 : Colors.black38,
                )
              ],
            ),
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (_) => SearchResultPage(
                          type: CategoryTypeEnum.bike,
                          currentFilter: ProductFilterModel(condition: 'bekas'),
                        )));
          },
          child: Container(
            padding: EdgeInsets.all(margin16),
            margin: EdgeInsets.only(bottom: margin16),
            decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                    color: isDarkTheme(context)
                        ? Colors.white54
                        : Colors.black54)),
            child: Row(
              children: [
                Expanded(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      Languages.of(context).usedLabel,
                      style: mainBodyFont(context, type: FontBodyType.body4)
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                  ],
                )),
                SizedBox(
                  width: margin16,
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: isDarkTheme(context) ? Colors.white30 : Colors.black38,
                )
              ],
            ),
          ),
        )
      ],
    );
  }
}
