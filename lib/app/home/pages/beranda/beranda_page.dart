import 'package:bandar_motor/app/cart/widgets/cart_widget.dart';
import 'package:bandar_motor/app/home/pages/search_page.dart';
import 'package:bandar_motor/app/home/viewmodel/beranda_vm.dart';
import 'package:bandar_motor/app/home/viewmodel/home_vm.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class BerandaPage extends StatelessWidget {
  final HomeVM modelHome;
  const BerandaPage({super.key, required this.modelHome});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<BerandaVM>.reactive(viewModelBuilder: () {
      return BerandaVM();
    }, onViewModelReady: (model) {
      model.onInit(context);
      model.categoryCubit.onLoadProductSubcategory(context);
    }, builder: (context, model, child) {
      return Column(
        children: [
          Container(
            padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + margin8,
                bottom: margin16,
                left: margin16,
                right: margin16),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                        child: RichText(
                      text: TextSpan(children: [
                        TextSpan(
                            text: 'Ban',
                            style: mainBodyFont(context,
                                type: FontBodyType.body1)),
                        TextSpan(
                            text: 'Dor',
                            style:
                                mainBodyFont(context, type: FontBodyType.body1)
                                    .copyWith(fontWeight: FontWeight.bold))
                      ]),
                    )),
                    SizedBox(
                      width: margin8,
                    ),
                    CartWidget.buildCartWidget(context,
                        child: Icon(
                          Icons.shopping_cart,
                          color: Theme.of(context).primaryColor,
                        )),
                    SizedBox(
                      width: margin24 / 2,
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const SearchPage()));
                      },
                      child: Icon(
                        Icons.search,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    // SizedBox(
                    //   width: margin24 / 2,
                    // ),
                    // GestureDetector(
                    //   onTap: () {
                    //     model.onChangeLanguage(context,
                    //         model.selectedLanguage == 'id' ? 'en' : 'id');
                    //   },
                    //   child: Container(
                    //     width: 35,
                    //     height: 35,
                    //     decoration: BoxDecoration(
                    //         borderRadius: BorderRadius.circular(8),
                    //         border: Border.all(
                    //             color: isDarkTheme(context)
                    //                 ? Colors.white12
                    //                 : Colors.black12),
                    //         image: DecorationImage(
                    //             fit: BoxFit.cover,
                    //             image: AssetImage(model.selectedLanguage == 'id'
                    //                 ? 'assets/id.png'
                    //                 : 'assets/en.png'))),
                    //   ),
                    // )
                  ],
                ),
                SizedBox(
                  height: margin16,
                ),
                SizedBox(
                  width: double.infinity,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(
                          model.getCategoryTitle(context).length, (index) {
                        return GestureDetector(
                          onTap: () {
                            model.onChangeCategory(context,
                                model.getCategoryType()[index], modelHome);
                          },
                          child: Container(
                            padding: EdgeInsets.only(
                              top: margin8,
                              bottom: margin8,
                              left: model.selectedCategory ==
                                      model.getCategoryType()[index]
                                  ? margin16
                                  : index == 0
                                      ? 0
                                      : margin8,
                              right: model.selectedCategory ==
                                      model.getCategoryType()[index]
                                  ? margin16
                                  : index !=
                                          model
                                                  .getCategoryTitle(context)
                                                  .length -
                                              1
                                      ? margin8
                                      : 0,
                            ),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: model.selectedCategory ==
                                        model.getCategoryType()[index]
                                    ? Theme.of(context).primaryColor
                                    : Colors.transparent),
                            child: Text(
                              model.getCategoryTitle(context)[index],
                              style: mainBody4.copyWith(
                                  color: model.selectedCategory ==
                                          model.getCategoryType()[index]
                                      ? Colors.white
                                      : isDarkTheme(context)
                                          ? Colors.white54
                                          : Colors.black54,
                                  fontWeight: model.selectedCategory ==
                                          model.getCategoryType()[index]
                                      ? FontWeight.bold
                                      : FontWeight.normal),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
                SizedBox(
                  height: margin16,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(Languages.of(context).location,
                        style: mainBodyFont(context,
                            type: FontBodyType.body5, textOpacity: 0.54)),
                    GestureDetector(
                      onTap: () {
                        model.onTapLocation(context);
                      },
                      child: Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            color: isDarkTheme(context)
                                ? Colors.white
                                : Colors.black87,
                            size: 15,
                          ),
                          const SizedBox(
                            width: 2,
                          ),
                          model.getLocationWidget(context),
                          SizedBox(
                            width: margin4,
                          ),
                          Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: isDarkTheme(context)
                                ? Colors.white
                                : Colors.black87,
                            size: 18,
                          )
                        ],
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
          Expanded(child: model.getDataSection())
        ],
      );
    });
  }
}
