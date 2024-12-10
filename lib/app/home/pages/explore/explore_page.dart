import 'package:bandar_motor/app/home/pages/explore_vm.dart';
import 'package:bandar_motor/app/home/widgets/explore_category_widget.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ExploreVM>.reactive(viewModelBuilder: () {
      return ExploreVM();
    }, onViewModelReady: (model) {
      model.onInit(context);
    }, builder: (context, model, child) {
      return StatusbarWidget(
          child: Scaffold(
        body: Column(
          children: [
            Container(
              padding: EdgeInsets.only(
                  top: margin16 + MediaQuery.of(context).padding.top,
                  left: margin16,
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
                  Text(
                    Languages.of(context).explore,
                    style: mainBodyFont(context, type: FontBodyType.body1)
                        .copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            Expanded(
                child: Row(
              children: [
                Flexible(
                  flex: 3,
                  child: SizedBox(
                    width: double.infinity,
                    height: double.infinity,
                    child: ListView(
                      padding: EdgeInsets.zero,
                      children: [
                        ExploreCategoryWidget(
                          title: Languages.of(context).condition,
                          icon: Icons.sell,
                          isActive: model.selectedIndex == 0,
                          onTap: () {
                            model.onChangeSelectedIndex(0);
                          },
                        ),
                        SizedBox(
                          height: margin8,
                        ),
                        ExploreCategoryWidget(
                          title: Languages.of(context).category,
                          icon: Icons.category,
                          isActive: model.selectedIndex == 1,
                          onTap: () {
                            model.onChangeSelectedIndex(1);
                          },
                        ),
                        SizedBox(
                          height: margin8,
                        ),
                        ExploreCategoryWidget(
                          title: Languages.of(context).merk,
                          icon: Icons.motorcycle,
                          isActive: model.selectedIndex == 2,
                          onTap: () {
                            model.onChangeSelectedIndex(2);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  height: double.infinity,
                  width: 1,
                  color: isDarkTheme(context) ? Colors.white12 : Colors.black12,
                ),
                Flexible(
                  flex: 7,
                  child: SizedBox(
                      width: double.infinity,
                      height: double.infinity,
                      child: model.screenWidget()),
                )
              ],
            ))
          ],
        ),
      ));
    });
  }
}
