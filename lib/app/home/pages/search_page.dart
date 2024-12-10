import 'package:bandar_motor/app/home/pages/search_result_page.dart';
import 'package:bandar_motor/app/home/viewmodel/beranda_vm.dart';
import 'package:bandar_motor/app/home/viewmodel/search_vm.dart';
import 'package:bandar_motor/app/product/cubits/product_cubit.dart';
import 'package:bandar_motor/app/product/cubits/product_state.dart';
import 'package:bandar_motor/app/product/cubits/sparepart_cubit.dart';
import 'package:bandar_motor/app/product/cubits/sparepart_state.dart';
import 'package:bandar_motor/app/product/product_detail_page.dart';
import 'package:bandar_motor/app/product/product_filter_model.dart';
import 'package:bandar_motor/app/product/sparepart_detail_page.dart';
import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/functions/currency_formater.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_textfield.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<SearchVM>.reactive(
        viewModelBuilder: () {
          return SearchVM();
        },
        onViewModelReady: (model) {},
        builder: (context, model, child) {
          return StatusbarWidget(
              child: Scaffold(
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                          color: isDarkTheme(context)
                              ? Colors.white
                              : Colors.black87,
                        ),
                      ),
                      SizedBox(
                        width: margin8,
                      ),
                      Text(
                        'Pencarian',
                        style: mainBodyFont(context, type: FontBodyType.body1)
                            .copyWith(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(
                      left: margin16, right: margin16, bottom: margin16),
                  child: CustomTextfield(
                    hintText: 'Cari..',
                    prefixWidget: const Icon(Icons.search),
                    onChanged: (value) {
                      model.onSearchChanged(context, value);
                    },
                  ),
                ),
                Expanded(
                    child: model.currentValue.isEmpty
                        ? Center(
                            child: Text(
                              'Silahkan mencari produk motor atau sparepart',
                              style: mainBodyFont(context,
                                  type: FontBodyType.body5),
                            ),
                          )
                        : ListView(padding: EdgeInsets.zero, children: [
                            Container(
                              margin:
                                  EdgeInsets.symmetric(horizontal: margin16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Motor',
                                    style: mainBodyFont(context,
                                            type: FontBodyType.body3)
                                        .copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  BlocBuilder<ProductCubit, ProductState>(
                                      bloc: model.productCubit,
                                      builder: (context, state) {
                                        if (state is ProductLoading) {
                                          return Container(
                                            margin:
                                                EdgeInsets.only(top: margin16),
                                            alignment: Alignment.center,
                                            child: CircularProgressIndicator(
                                              color: Theme.of(context)
                                                  .primaryColor,
                                            ),
                                          );
                                        } else if (state is ProductListLoaded) {
                                          int maxDataShow =
                                              state.data.data.length > 3
                                                  ? 3
                                                  : state.data.data.length;

                                          return Column(
                                            children: [
                                              Column(
                                                children: List.generate(
                                                    maxDataShow, (index) {
                                                  return GestureDetector(
                                                    onTap: () {
                                                      Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                              builder: (_) =>
                                                                  ProductDetailPage(
                                                                      id: state
                                                                          .data
                                                                          .data[
                                                                              index]
                                                                          .slug)));
                                                    },
                                                    child: Container(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              vertical:
                                                                  margin16),
                                                      decoration: BoxDecoration(
                                                          color: Colors
                                                              .transparent,
                                                          border: Border(
                                                              bottom: BorderSide(
                                                                  color: index == maxDataShow - 1
                                                                      ? Colors.transparent
                                                                      : isDarkTheme(context)
                                                                          ? Colors.white12
                                                                          : Colors.black12))),
                                                      child: Row(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Container(
                                                            width: 45,
                                                            height: 45,
                                                            decoration: BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                        8),
                                                                color: isDarkTheme(
                                                                        context)
                                                                    ? Colors
                                                                        .white12
                                                                    : Colors
                                                                        .black12,
                                                                image: DecorationImage(
                                                                    image: NetworkImage(
                                                                        "$baseUrlStorage/${state.data.data[index].thumbnailUrl}"),
                                                                    fit: BoxFit
                                                                        .cover)),
                                                          ),
                                                          SizedBox(
                                                            width: margin24 / 2,
                                                          ),
                                                          Expanded(
                                                              child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Row(
                                                                children: [
                                                                  Container(
                                                                    padding: EdgeInsets.symmetric(
                                                                        vertical:
                                                                            margin4,
                                                                        horizontal:
                                                                            12),
                                                                    decoration: BoxDecoration(
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                                8),
                                                                        color: state.data.data[index].condition ==
                                                                                'baru'
                                                                            ? Colors.green
                                                                            : Colors.orange),
                                                                    child: Text(
                                                                      state.data.data[index].condition ==
                                                                              'baru'
                                                                          ? 'Baru'
                                                                          : 'Bekas',
                                                                      style: mainBody5.copyWith(
                                                                          color:
                                                                              Colors.white),
                                                                    ),
                                                                  ),
                                                                  SizedBox(
                                                                    width:
                                                                        margin4,
                                                                  ),
                                                                  Container(
                                                                    padding: EdgeInsets.symmetric(
                                                                        vertical:
                                                                            margin4,
                                                                        horizontal:
                                                                            12),
                                                                    decoration: BoxDecoration(
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                                8),
                                                                        border: Border.all(
                                                                            color:
                                                                                Colors.green)),
                                                                    child: Text(
                                                                      state
                                                                          .data
                                                                          .data[
                                                                              index]
                                                                          .year,
                                                                      style: mainBody5.copyWith(
                                                                          color:
                                                                              Colors.green),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              SizedBox(
                                                                height: margin4,
                                                              ),
                                                              Text(
                                                                state
                                                                    .data
                                                                    .data[index]
                                                                    .name,
                                                                maxLines: 1,
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                                style: mainBodyFont(
                                                                        context,
                                                                        type: FontBodyType
                                                                            .body5,
                                                                        textOpacity:
                                                                            0.54)
                                                                    .copyWith(
                                                                        fontSize:
                                                                            12),
                                                              ),
                                                              Text(
                                                                moneyChanger(state
                                                                    .data
                                                                    .data[index]
                                                                    .price),
                                                                style: mainBodyFont(
                                                                        context,
                                                                        type: FontBodyType
                                                                            .body4)
                                                                    .copyWith(
                                                                  fontSize: 12,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                              ),
                                                            ],
                                                          ))
                                                        ],
                                                      ),
                                                    ),
                                                  );
                                                }),
                                              ),
                                              maxDataShow == 3
                                                  ? Container(
                                                      padding: EdgeInsets.only(
                                                          top: margin8,
                                                          bottom: margin16),
                                                      decoration: BoxDecoration(
                                                          border: Border(
                                                              bottom: BorderSide(
                                                                  color: isDarkTheme(
                                                                          context)
                                                                      ? Colors
                                                                          .white12
                                                                      : Colors
                                                                          .black12))),
                                                      alignment:
                                                          Alignment.center,
                                                      child: GestureDetector(
                                                        onTap: () {
                                                          Navigator.push(
                                                              context,
                                                              MaterialPageRoute(
                                                                  builder: (_) =>
                                                                      SearchResultPage(
                                                                        currentFilter:
                                                                            ProductFilterModel(search: model.currentValue),
                                                                        type: CategoryTypeEnum
                                                                            .bike,
                                                                      )));
                                                        },
                                                        child: RichText(
                                                          text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                    text:
                                                                        'Lihat semua hasil pencarian ',
                                                                    style: mainBodyFont(
                                                                        context,
                                                                        type: FontBodyType
                                                                            .body5)),
                                                                TextSpan(
                                                                    text:
                                                                        '"${model.currentValue}" ',
                                                                    style: mainBodyFont(
                                                                            context,
                                                                            type: FontBodyType
                                                                                .body5)
                                                                        .copyWith(
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            color: Theme.of(context).primaryColor)),
                                                                TextSpan(
                                                                    text:
                                                                        'kategori motor',
                                                                    style: mainBodyFont(
                                                                        context,
                                                                        type: FontBodyType
                                                                            .body5)),
                                                              ]),
                                                        ),
                                                      ),
                                                    )
                                                  : Container()
                                            ],
                                          );
                                        }

                                        return Container();
                                      }),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: margin16,
                            ),
                            Container(
                              margin:
                                  EdgeInsets.symmetric(horizontal: margin16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Sparepart',
                                    style: mainBodyFont(context,
                                            type: FontBodyType.body3)
                                        .copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  BlocBuilder<SparepartCubit, SparepartState>(
                                      bloc: model.sparepartCubit,
                                      builder: (context, state) {
                                        if (state is SparepartLoading) {
                                          return Container(
                                            margin:
                                                EdgeInsets.only(top: margin16),
                                            alignment: Alignment.center,
                                            child: CircularProgressIndicator(
                                              color: Theme.of(context)
                                                  .primaryColor,
                                            ),
                                          );
                                        } else if (state is SparepartLoaded) {
                                          int maxDataShow =
                                              state.data.data.length > 3
                                                  ? 3
                                                  : state.data.data.length;

                                          return Column(
                                            children: [
                                              Column(
                                                children: List.generate(
                                                    maxDataShow, (index) {
                                                  return GestureDetector(
                                                    onTap: () {
                                                      Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                              builder: (_) =>
                                                                  SparepartDetailPage(
                                                                      slug: state
                                                                          .data
                                                                          .data[
                                                                              index]
                                                                          .slug,
                                                                      id: state
                                                                          .data
                                                                          .data[
                                                                              index]
                                                                          .id)));
                                                    },
                                                    child: Container(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              vertical:
                                                                  margin16),
                                                      decoration: BoxDecoration(
                                                          border: Border(
                                                              bottom: BorderSide(
                                                                  color: index == maxDataShow - 1
                                                                      ? Colors.transparent
                                                                      : isDarkTheme(context)
                                                                          ? Colors.white12
                                                                          : Colors.black12))),
                                                      child: Row(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Container(
                                                            width: 45,
                                                            height: 45,
                                                            decoration: BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                        8),
                                                                color: isDarkTheme(
                                                                        context)
                                                                    ? Colors
                                                                        .white12
                                                                    : Colors
                                                                        .black12,
                                                                image: DecorationImage(
                                                                    image: NetworkImage(
                                                                        "$baseUrlStorage/${state.data.data[index].thumbnailUrl}"),
                                                                    fit: BoxFit
                                                                        .cover)),
                                                          ),
                                                          SizedBox(
                                                            width: margin24 / 2,
                                                          ),
                                                          Expanded(
                                                              child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Row(
                                                                children: [
                                                                  Container(
                                                                    padding: EdgeInsets.symmetric(
                                                                        vertical:
                                                                            margin4,
                                                                        horizontal:
                                                                            12),
                                                                    decoration: BoxDecoration(
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                                8),
                                                                        color: state.data.data[index].condition ==
                                                                                'baru'
                                                                            ? Colors.green
                                                                            : Colors.orange),
                                                                    child: Text(
                                                                      state.data.data[index].condition ==
                                                                              'baru'
                                                                          ? 'Baru'
                                                                          : 'Bekas',
                                                                      style: mainBody5.copyWith(
                                                                          color:
                                                                              Colors.white),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              SizedBox(
                                                                height: margin4,
                                                              ),
                                                              Text(
                                                                state
                                                                    .data
                                                                    .data[index]
                                                                    .name,
                                                                maxLines: 1,
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                                style: mainBodyFont(
                                                                        context,
                                                                        type: FontBodyType
                                                                            .body5,
                                                                        textOpacity:
                                                                            0.54)
                                                                    .copyWith(
                                                                        fontSize:
                                                                            12),
                                                              ),
                                                              Text(
                                                                moneyChanger(state
                                                                    .data
                                                                    .data[index]
                                                                    .price),
                                                                style: mainBodyFont(
                                                                        context,
                                                                        type: FontBodyType
                                                                            .body4)
                                                                    .copyWith(
                                                                  fontSize: 12,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                              ),
                                                            ],
                                                          ))
                                                        ],
                                                      ),
                                                    ),
                                                  );
                                                }),
                                              ),
                                              maxDataShow == 3
                                                  ? GestureDetector(
                                                      onTap: () {
                                                        Navigator.push(
                                                            context,
                                                            MaterialPageRoute(
                                                                builder: (_) =>
                                                                    SearchResultPage(
                                                                      currentFilter:
                                                                          ProductFilterModel(
                                                                              search: model.currentValue),
                                                                      type: CategoryTypeEnum
                                                                          .sparepart,
                                                                    )));
                                                      },
                                                      child: Container(
                                                        padding:
                                                            EdgeInsets.only(
                                                                top: margin8,
                                                                bottom:
                                                                    margin16),
                                                        decoration: BoxDecoration(
                                                            border: Border(
                                                                bottom: BorderSide(
                                                                    color: isDarkTheme(
                                                                            context)
                                                                        ? Colors
                                                                            .white12
                                                                        : Colors
                                                                            .black12))),
                                                        alignment:
                                                            Alignment.center,
                                                        child: RichText(
                                                          text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                    text:
                                                                        'Lihat semua hasil pencarian ',
                                                                    style: mainBodyFont(
                                                                        context,
                                                                        type: FontBodyType
                                                                            .body5)),
                                                                TextSpan(
                                                                    text:
                                                                        '"${model.currentValue}" ',
                                                                    style: mainBodyFont(
                                                                            context,
                                                                            type: FontBodyType
                                                                                .body5)
                                                                        .copyWith(
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            color: Theme.of(context).primaryColor)),
                                                                TextSpan(
                                                                    text:
                                                                        'kategori sparepart',
                                                                    style: mainBodyFont(
                                                                        context,
                                                                        type: FontBodyType
                                                                            .body5)),
                                                              ]),
                                                        ),
                                                      ),
                                                    )
                                                  : Container()
                                            ],
                                          );
                                        }

                                        return Container();
                                      }),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: margin16,
                            ),
                            Container(
                              margin:
                                  EdgeInsets.symmetric(horizontal: margin16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Apparel',
                                    style: mainBodyFont(context,
                                            type: FontBodyType.body3)
                                        .copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  BlocBuilder<SparepartCubit, SparepartState>(
                                      bloc: model.apparelCubit,
                                      builder: (context, state) {
                                        if (state is SparepartLoading) {
                                          return Container(
                                            margin:
                                                EdgeInsets.only(top: margin16),
                                            alignment: Alignment.center,
                                            child: CircularProgressIndicator(
                                              color: Theme.of(context)
                                                  .primaryColor,
                                            ),
                                          );
                                        } else if (state is SparepartLoaded) {
                                          int maxDataShow =
                                              state.data.data.length > 3
                                                  ? 3
                                                  : state.data.data.length;

                                          return Column(
                                            children: [
                                              Column(
                                                children: List.generate(
                                                    maxDataShow, (index) {
                                                  return GestureDetector(
                                                    onTap: () {
                                                      Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                              builder: (_) =>
                                                                  SparepartDetailPage(
                                                                      slug: state
                                                                          .data
                                                                          .data[
                                                                              index]
                                                                          .slug,
                                                                      id: state
                                                                          .data
                                                                          .data[
                                                                              index]
                                                                          .id)));
                                                    },
                                                    child: Container(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              vertical:
                                                                  margin16),
                                                      decoration: BoxDecoration(
                                                          border: Border(
                                                              bottom: BorderSide(
                                                                  color: index == maxDataShow - 1
                                                                      ? Colors.transparent
                                                                      : isDarkTheme(context)
                                                                          ? Colors.white12
                                                                          : Colors.black12))),
                                                      child: Row(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Container(
                                                            width: 45,
                                                            height: 45,
                                                            decoration: BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                        8),
                                                                color: isDarkTheme(
                                                                        context)
                                                                    ? Colors
                                                                        .white12
                                                                    : Colors
                                                                        .black12,
                                                                image: DecorationImage(
                                                                    image: NetworkImage(
                                                                        "$baseUrlStorage/${state.data.data[index].thumbnailUrl}"),
                                                                    fit: BoxFit
                                                                        .cover)),
                                                          ),
                                                          SizedBox(
                                                            width: margin24 / 2,
                                                          ),
                                                          Expanded(
                                                              child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Row(
                                                                children: [
                                                                  Container(
                                                                    padding: EdgeInsets.symmetric(
                                                                        vertical:
                                                                            margin4,
                                                                        horizontal:
                                                                            12),
                                                                    decoration: BoxDecoration(
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                                8),
                                                                        color: state.data.data[index].condition ==
                                                                                'baru'
                                                                            ? Colors.green
                                                                            : Colors.orange),
                                                                    child: Text(
                                                                      state.data.data[index].condition ==
                                                                              'baru'
                                                                          ? 'Baru'
                                                                          : 'Bekas',
                                                                      style: mainBody5.copyWith(
                                                                          color:
                                                                              Colors.white),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              SizedBox(
                                                                height: margin4,
                                                              ),
                                                              Text(
                                                                state
                                                                    .data
                                                                    .data[index]
                                                                    .name,
                                                                maxLines: 1,
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                                style: mainBodyFont(
                                                                        context,
                                                                        type: FontBodyType
                                                                            .body5,
                                                                        textOpacity:
                                                                            0.54)
                                                                    .copyWith(
                                                                        fontSize:
                                                                            12),
                                                              ),
                                                              Text(
                                                                moneyChanger(state
                                                                    .data
                                                                    .data[index]
                                                                    .price),
                                                                style: mainBodyFont(
                                                                        context,
                                                                        type: FontBodyType
                                                                            .body4)
                                                                    .copyWith(
                                                                  fontSize: 12,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                              ),
                                                            ],
                                                          ))
                                                        ],
                                                      ),
                                                    ),
                                                  );
                                                }),
                                              ),
                                              maxDataShow == 3
                                                  ? GestureDetector(
                                                      onTap: () {
                                                        Navigator.push(
                                                            context,
                                                            MaterialPageRoute(
                                                                builder: (_) =>
                                                                    SearchResultPage(
                                                                      currentFilter:
                                                                          ProductFilterModel(
                                                                              search: model.currentValue),
                                                                      type: CategoryTypeEnum
                                                                          .apparel,
                                                                    )));
                                                      },
                                                      child: Container(
                                                        padding:
                                                            EdgeInsets.only(
                                                                top: margin8,
                                                                bottom:
                                                                    margin16),
                                                        decoration: BoxDecoration(
                                                            border: Border(
                                                                bottom: BorderSide(
                                                                    color: isDarkTheme(
                                                                            context)
                                                                        ? Colors
                                                                            .white12
                                                                        : Colors
                                                                            .black12))),
                                                        alignment:
                                                            Alignment.center,
                                                        child: RichText(
                                                          text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                    text:
                                                                        'Lihat semua hasil pencarian ',
                                                                    style: mainBodyFont(
                                                                        context,
                                                                        type: FontBodyType
                                                                            .body5)),
                                                                TextSpan(
                                                                    text:
                                                                        '"${model.currentValue}" ',
                                                                    style: mainBodyFont(
                                                                            context,
                                                                            type: FontBodyType
                                                                                .body5)
                                                                        .copyWith(
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            color: Theme.of(context).primaryColor)),
                                                                TextSpan(
                                                                    text:
                                                                        'kategori apparel',
                                                                    style: mainBodyFont(
                                                                        context,
                                                                        type: FontBodyType
                                                                            .body5)),
                                                              ]),
                                                        ),
                                                      ),
                                                    )
                                                  : Container()
                                            ],
                                          );
                                        }

                                        return Container();
                                      }),
                                ],
                              ),
                            )
                          ])),
              ],
            ),
          ));
        });
  }
}
