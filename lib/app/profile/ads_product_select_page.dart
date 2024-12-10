import 'package:bandar_motor/app/home/viewmodel/beranda_vm.dart';
import 'package:bandar_motor/app/product/cubits/product_cubit.dart';
import 'package:bandar_motor/app/product/cubits/product_state.dart';
import 'package:bandar_motor/app/profile/pages/my_product/my_product_detail_page.dart';
import 'package:bandar_motor/app/profile/viewmodel/my_product_vm.dart';
import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/functions/currency_formater.dart';
import 'package:bandar_motor/shared/models/product_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:bandar_motor/shared/widgets/failed_data_widget.dart';
import 'package:bandar_motor/shared/widgets/no_data_widget.dart';
import 'package:bandar_motor/shared/widgets/pagination_list_widget.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class AdsProductSelectPage extends StatelessWidget {
  const AdsProductSelectPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MyProductVM>.reactive(viewModelBuilder: () {
      return MyProductVM();
    }, onViewModelReady: (model) {
      model.productCubit.onLoadMyProduct(context);
    }, builder: (context, model, child) {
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
                    'Pilih Produk',
                    style: mainBodyFont(context, type: FontBodyType.body2)
                        .copyWith(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Silahkan pilih produk yang akan diiklankan',
                    style: mainBodyFont(context, type: FontBodyType.body5),
                  )
                ],
              ),
            ),
            Container(
              width: double.infinity,
              margin: EdgeInsets.only(
                  top: margin16, bottom: margin16, left: margin16),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(
                      model.getCategoryTitle(context).length, (index) {
                    return GestureDetector(
                      onTap: () {
                        model.onChangeCategory(
                            context, model.getCategoryType()[index]);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            vertical: margin8, horizontal: margin16),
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
            Expanded(
                child: model.selectedCategory == CategoryTypeEnum.bike
                    ? BlocBuilder<ProductCubit, ProductState>(
                        bloc: model.productCubit,
                        builder: (context, state) {
                          if (state is ProductLoading) {
                            return Center(
                              child: CircularProgressIndicator(
                                color: Theme.of(context).primaryColor,
                              ),
                            );
                          } else if (state is ProductListLoaded) {
                            if (state.data.data.isEmpty) {
                              return const NoDataWidget();
                            }
                            return PaginationWidgetListview(
                              onEndPage: () {},
                              onRefresh: () {},
                              isLoading: false,
                              child: Column(
                                children: [
                                  Column(
                                    children: List.generate(
                                        state.data.data.length, (index) {
                                      ProductModel data =
                                          state.data.data[index];
                                      return GestureDetector(
                                        onTap: () async {
                                          bool? result = await Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (_) =>
                                                      MyProductDetailPage(
                                                        slug: data.slug,
                                                      )));

                                          if (result != null &&
                                              context.mounted) {
                                            model.productCubit
                                                .onLoadMyProduct(context);
                                          }
                                        },
                                        child: Container(
                                          margin: EdgeInsets.only(
                                              right: margin16, left: margin8),
                                          padding: index == 0
                                              ? EdgeInsets.only(
                                                  bottom: margin16)
                                              : EdgeInsets.symmetric(
                                                  vertical: margin16),
                                          decoration: BoxDecoration(
                                              border: Border(
                                                  bottom: BorderSide(
                                                      color:
                                                          isDarkTheme(context)
                                                              ? Colors.white12
                                                              : Colors
                                                                  .black12))),
                                          child: Row(
                                            children: [
                                              Checkbox(
                                                  value: false,
                                                  shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              4)),
                                                  onChanged: (value) {}),
                                              Container(
                                                width: 65,
                                                height: 65,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                    image: DecorationImage(
                                                        fit: BoxFit.cover,
                                                        image: NetworkImage(
                                                            "$baseUrlStorage/${state.data.data[index].thumbnailUrl}"))),
                                              ),
                                              SizedBox(
                                                width: margin16,
                                              ),
                                              Expanded(
                                                  child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            vertical: margin4,
                                                            horizontal:
                                                                margin24 / 2),
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8),
                                                        color: data.statusProduct
                                                                    .toString()
                                                                    .toUpperCase() ==
                                                                'REVIEW'
                                                            ? Colors.orange
                                                            : data.statusProduct
                                                                        .toString()
                                                                        .toUpperCase() ==
                                                                    'ACTIVE'
                                                                ? Colors.green
                                                                : Colors.red),
                                                    child: Text(
                                                      data.statusProduct
                                                          .toString()
                                                          .toUpperCase(),
                                                      style: mainBody6.copyWith(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.white),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: margin4,
                                                  ),
                                                  Text(
                                                    data.name,
                                                    style: mainBodyFont(context,
                                                        type:
                                                            FontBodyType.body5),
                                                  ),
                                                  Text(
                                                    moneyChanger(data.price),
                                                    style: mainBody5.copyWith(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Theme.of(context)
                                                            .primaryColor),
                                                  ),
                                                ],
                                              )),
                                            ],
                                          ),
                                        ),
                                      );
                                    }),
                                  ),
                                ],
                              ),
                            );
                          } else {
                            return FailedDataWidget(
                              onRetry: () {
                                model.onChangeCategory(
                                    context, model.selectedCategory);
                              },
                            );
                          }
                        },
                      )
                    : Center(
                        child: Text(
                          'Coming Soon',
                          style: mainBodyFont(context),
                        ),
                      )),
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
    });
  }
}
