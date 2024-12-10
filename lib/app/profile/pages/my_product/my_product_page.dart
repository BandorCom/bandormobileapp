import 'package:bandar_motor/app/home/viewmodel/beranda_vm.dart';
import 'package:bandar_motor/app/product/cubits/product_cubit.dart';
import 'package:bandar_motor/app/product/cubits/product_state.dart';
import 'package:bandar_motor/app/product/cubits/sparepart_cubit.dart';
import 'package:bandar_motor/app/product/cubits/sparepart_state.dart';
import 'package:bandar_motor/app/profile/ads_option_page.dart';
import 'package:bandar_motor/app/profile/pages/my_product/my_product_detail_page.dart';
import 'package:bandar_motor/app/profile/pages/my_sparepart/my_sparepart_detail_page.dart';
import 'package:bandar_motor/app/profile/viewmodel/my_product_vm.dart';
import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/functions/currency_formater.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/models/product_model.dart';
import 'package:bandar_motor/shared/models/sparepart_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/failed_data_widget.dart';
import 'package:bandar_motor/shared/widgets/no_data_widget.dart';
import 'package:bandar_motor/shared/widgets/pagination_list_widget.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class MyProductPage extends StatelessWidget {
  const MyProductPage({super.key});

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
              Container(
                margin: EdgeInsets.only(
                    left: margin16,
                    right: margin16,
                    top: margin24 + MediaQuery.of(context).padding.top,
                    bottom: margin16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Icon(
                        Icons.arrow_back,
                        color: isDarkTheme(context)
                            ? Colors.white
                            : Colors.black87,
                      ),
                    ),
                    SizedBox(
                      height: margin16,
                    ),
                    Text(
                      Languages.of(context).myProduct,
                      style: mainBodyFont(context, type: FontBodyType.body1)
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.only(top: margin8, bottom: margin16),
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
                  ],
                ),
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
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (_) =>
                                                    const AdsOptionPage()));
                                      },
                                      child: Container(
                                        margin: EdgeInsets.symmetric(
                                            horizontal: margin16),
                                        padding: EdgeInsets.all(margin16),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            color: Theme.of(context)
                                                .primaryColor
                                                .withOpacity(0.2)),
                                        child: Row(
                                          children: [
                                            SizedBox(
                                              width: 40,
                                              height: 40,
                                              child: Image.asset(
                                                  'assets/sales.png'),
                                            ),
                                            SizedBox(
                                              width: margin16,
                                            ),
                                            Expanded(
                                                child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Iklan',
                                                  style: mainBodyFont(context,
                                                          type: FontBodyType
                                                              .body3)
                                                      .copyWith(
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                Text(
                                                  'Naikan atau percepat penjualan produkmu dengan menggunakan iklan',
                                                  style: mainBodyFont(context,
                                                      type: FontBodyType.body5),
                                                )
                                              ],
                                            )),
                                            SizedBox(
                                              width: margin16,
                                            ),
                                            Icon(
                                              Icons.arrow_forward_ios_rounded,
                                              color: isDarkTheme(context)
                                                  ? Colors.white
                                                  : Colors.black54,
                                              size: 14,
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: margin16,
                                    ),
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
                                            margin: EdgeInsets.symmetric(
                                                horizontal: margin16),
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
                                                        style:
                                                            mainBody6.copyWith(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: Colors
                                                                    .white),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      height: margin4,
                                                    ),
                                                    Text(
                                                      data.name,
                                                      style: mainBodyFont(
                                                          context,
                                                          type: FontBodyType
                                                              .body5),
                                                    ),
                                                    Text(
                                                      moneyChanger(data.price),
                                                      style: mainBody5.copyWith(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Theme.of(
                                                                  context)
                                                              .primaryColor),
                                                    ),
                                                    SizedBox(
                                                      height: margin4,
                                                    ),
                                                    Row(
                                                      children: [
                                                        const Icon(
                                                          Icons.favorite,
                                                          color: Colors.red,
                                                          size: 16,
                                                        ),
                                                        SizedBox(
                                                          width: margin4,
                                                        ),
                                                        Text(
                                                          data.likes.toString(),
                                                          style: mainBody5
                                                              .copyWith(
                                                                  color: Colors
                                                                      .red,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold),
                                                        )
                                                      ],
                                                    )
                                                  ],
                                                )),
                                                SizedBox(
                                                  width: margin16,
                                                ),
                                                Icon(
                                                  Icons
                                                      .arrow_forward_ios_rounded,
                                                  size: 16,
                                                  color: isDarkTheme(context)
                                                      ? Colors.white30
                                                      : Colors.black38,
                                                )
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
                      : BlocBuilder<SparepartCubit, SparepartState>(
                          bloc: model.sparepartCubit,
                          builder: (context, state) {
                            if (state is SparepartLoading) {
                              return Center(
                                child: CircularProgressIndicator(
                                  color: Theme.of(context).primaryColor,
                                ),
                              );
                            } else if (state is SparepartLoaded) {
                              if (state.data.data.isEmpty) {
                                return const NoDataWidget();
                              }
                              return PaginationWidgetListview(
                                onEndPage: () {},
                                onRefresh: () {},
                                isLoading: false,
                                child: Column(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (_) =>
                                                    const AdsOptionPage()));
                                      },
                                      child: Container(
                                        margin: EdgeInsets.symmetric(
                                            horizontal: margin16),
                                        padding: EdgeInsets.all(margin16),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            color: Theme.of(context)
                                                .primaryColor
                                                .withOpacity(0.2)),
                                        child: Row(
                                          children: [
                                            SizedBox(
                                              width: 40,
                                              height: 40,
                                              child: Image.asset(
                                                  'assets/sales.png'),
                                            ),
                                            SizedBox(
                                              width: margin16,
                                            ),
                                            Expanded(
                                                child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Iklan',
                                                  style: mainBodyFont(context,
                                                          type: FontBodyType
                                                              .body3)
                                                      .copyWith(
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                Text(
                                                  'Naikan atau percepat penjualan produkmu dengan menggunakan iklan',
                                                  style: mainBodyFont(context,
                                                      type: FontBodyType.body5),
                                                )
                                              ],
                                            )),
                                            SizedBox(
                                              width: margin16,
                                            ),
                                            Icon(
                                              Icons.arrow_forward_ios_rounded,
                                              color: isDarkTheme(context)
                                                  ? Colors.white
                                                  : Colors.black54,
                                              size: 14,
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: margin16,
                                    ),
                                    Column(
                                      children: List.generate(
                                          state.data.data.length, (index) {
                                        SparepartModel data =
                                            state.data.data[index];
                                        return GestureDetector(
                                          onTap: () async {
                                            bool? result = await Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (_) =>
                                                        MySparepartDetailPage(
                                                          slug: data.slug,
                                                          category: model
                                                              .selectedCategory,
                                                        )));

                                            if (result != null &&
                                                context.mounted) {
                                              model.sparepartCubit
                                                  .onLoadMySparepart(context);
                                            }
                                          },
                                          child: Container(
                                            margin: EdgeInsets.symmetric(
                                                horizontal: margin16),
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
                                                    // Container(
                                                    //   padding:
                                                    //       EdgeInsets.symmetric(
                                                    //           vertical: margin4,
                                                    //           horizontal:
                                                    //               margin24 / 2),
                                                    //   decoration: BoxDecoration(
                                                    //       borderRadius:
                                                    //           BorderRadius
                                                    //               .circular(8),
                                                    //       color: data.statusProduct
                                                    //                   .toString()
                                                    //                   .toUpperCase() ==
                                                    //               'REVIEW'
                                                    //           ? Colors.orange
                                                    //           : data.statusProduct
                                                    //                       .toString()
                                                    //                       .toUpperCase() ==
                                                    //                   'ACTIVE'
                                                    //               ? Colors.green
                                                    //               : Colors.red),
                                                    //   child: Text(
                                                    //     data.statusProduct
                                                    //         .toString()
                                                    //         .toUpperCase(),
                                                    //     style:
                                                    //         mainBody6.copyWith(
                                                    //             fontWeight:
                                                    //                 FontWeight
                                                    //                     .bold,
                                                    //             color: Colors
                                                    //                 .white),
                                                    //   ),
                                                    // ),
                                                    // SizedBox(
                                                    //   height: margin4,
                                                    // ),
                                                    Text(
                                                      data.name,
                                                      style: mainBodyFont(
                                                          context,
                                                          type: FontBodyType
                                                              .body5),
                                                    ),
                                                    Text(
                                                      moneyChanger(data.price),
                                                      style: mainBody5.copyWith(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Theme.of(
                                                                  context)
                                                              .primaryColor),
                                                    ),
                                                    // SizedBox(
                                                    //   height: margin4,
                                                    // ),
                                                    // Row(
                                                    //   children: [
                                                    //     const Icon(
                                                    //       Icons.favorite,
                                                    //       color: Colors.red,
                                                    //       size: 16,
                                                    //     ),
                                                    //     SizedBox(
                                                    //       width: margin4,
                                                    //     ),
                                                    //     Text(
                                                    //       data.likes.toString(),
                                                    //       style: mainBody5
                                                    //           .copyWith(
                                                    //               color: Colors
                                                    //                   .red,
                                                    //               fontWeight:
                                                    //                   FontWeight
                                                    //                       .bold),
                                                    //     )
                                                    //   ],
                                                    // )
                                                  ],
                                                )),
                                                SizedBox(
                                                  width: margin16,
                                                ),
                                                Icon(
                                                  Icons
                                                      .arrow_forward_ios_rounded,
                                                  size: 16,
                                                  color: isDarkTheme(context)
                                                      ? Colors.white30
                                                      : Colors.black38,
                                                )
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
                        ))
            ],
          ),
        ),
      );
    });
  }
}
