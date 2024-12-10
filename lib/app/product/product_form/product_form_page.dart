import 'package:bandar_motor/app/product/product_form_vm.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class ProductFormPage extends StatelessWidget {
  const ProductFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ProductFormVM>.reactive(viewModelBuilder: () {
      return ProductFormVM();
    }, onViewModelReady: (model) {
      model.categoryCubit.onLoadMenuCategory(context, onDataReady: (data) {});
    }, builder: (context, model, child) {
      return StatusbarWidget(
          child: PopScope(
        canPop: model.pageIndex == 0,
        onPopInvoked: (value) {
          if (model.pageIndex != 0) {
            model.onChangePageIndex(model.pageIndex - 1);
          }
        },
        child: Scaffold(
          body: ListView(
            padding: EdgeInsets.zero,
            children: [
              SizedBox(
                height: MediaQuery.of(context).padding.top + margin24,
              ),
              Container(
                  margin: EdgeInsets.symmetric(horizontal: margin16),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () {
                            if (model.pageIndex != 0) {
                              model.onChangePageIndex(model.pageIndex - 1);
                            } else {
                              Navigator.pop(context);
                            }
                          },
                          child: Icon(
                            Icons.arrow_back,
                            color: isDarkTheme(context)
                                ? Colors.white
                                : Colors.black87,
                          ),
                        ),
                        SizedBox(
                          height: margin8,
                        ),
                        Text(
                          '${Languages.of(context).sell} ${model.selectedNameCategory ?? 'Produk'}',
                          style: mainBodyFont(context, type: FontBodyType.body1)
                              .copyWith(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          model.getDescPage(context),
                          style: mainBodyFont(context,
                              type: FontBodyType.body5, textOpacity: 0.54),
                        ),
                        SizedBox(
                          height: margin16,
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 30),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Theme.of(context).primaryColor),
                                alignment: Alignment.center,
                                child: model.pageIndex >= 1
                                    ? const Icon(
                                        Icons.check,
                                        size: 16,
                                        color: Colors.white,
                                      )
                                    : Container(),
                              ),
                              Expanded(
                                  child: Container(
                                width: double.infinity,
                                height: 1,
                                color: isDarkTheme(context)
                                    ? Colors.white12
                                    : Colors.black12,
                              )),
                              Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: model.pageIndex >= 1
                                        ? Theme.of(context).primaryColor
                                        : Colors.grey),
                                child: model.pageIndex >= 2
                                    ? const Icon(
                                        Icons.check,
                                        size: 16,
                                        color: Colors.white,
                                      )
                                    : Container(),
                              ),
                              Expanded(
                                  child: Container(
                                width: double.infinity,
                                height: 1,
                                color: isDarkTheme(context)
                                    ? Colors.white12
                                    : Colors.black12,
                              )),
                              Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: model.pageIndex >= 2
                                        ? Theme.of(context).primaryColor
                                        : Colors.grey),
                                child: model.pageIndex >= 3
                                    ? const Icon(
                                        Icons.check,
                                        size: 16,
                                        color: Colors.white,
                                      )
                                    : Container(),
                              ),
                              Expanded(
                                  child: Container(
                                width: double.infinity,
                                height: 1,
                                color: isDarkTheme(context)
                                    ? Colors.white12
                                    : Colors.black12,
                              )),
                              Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: model.pageIndex >= 3
                                        ? Theme.of(context).primaryColor
                                        : Colors.grey),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: margin4,
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 15),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 60,
                                child: Text(
                                  Languages.of(context).category,
                                  textAlign: TextAlign.center,
                                  style: mainBodyFont(context,
                                          type: FontBodyType.body6)
                                      .copyWith(
                                          fontWeight: FontWeight.bold,
                                          color:
                                              Theme.of(context).primaryColor),
                                ),
                              ),
                              Expanded(child: Container()),
                              SizedBox(
                                width: 60,
                                child: Text(
                                  Languages.of(context).photo,
                                  textAlign: TextAlign.center,
                                  style: model.pageIndex >= 1
                                      ? mainBody6.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: Theme.of(context).primaryColor)
                                      : mainBodyFont(context,
                                          type: FontBodyType.body6,
                                          textOpacity: 0.54),
                                ),
                              ),
                              Expanded(child: Container()),
                              SizedBox(
                                width: 60,
                                child: Text(
                                  Languages.of(context).information,
                                  textAlign: TextAlign.center,
                                  style: model.pageIndex >= 2
                                      ? mainBody6.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: Theme.of(context).primaryColor)
                                      : mainBodyFont(context,
                                          type: FontBodyType.body6,
                                          textOpacity: 0.54),
                                ),
                              ),
                              Expanded(child: Container()),
                              SizedBox(
                                width: 60,
                                child: Text(
                                  Languages.of(context).detail,
                                  textAlign: TextAlign.center,
                                  style: model.pageIndex >= 3
                                      ? mainBody6.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: Theme.of(context).primaryColor)
                                      : mainBodyFont(context,
                                          type: FontBodyType.body6,
                                          textOpacity: 0.54),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: margin32,
                        ),
                        model.getPageWidget()
                      ])),
            ],
          ),
        ),
      ));
    });
  }
}
