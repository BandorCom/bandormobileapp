import 'package:bandar_motor/app/cart/cart_vm.dart';
import 'package:bandar_motor/app/cart/cubits/cart_cubit.dart';
import 'package:bandar_motor/app/cart/cubits/cart_state.dart';
import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/functions/currency_formater.dart';
import 'package:bandar_motor/shared/models/cart_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/failed_data_widget.dart';
import 'package:bandar_motor/shared/widgets/no_data_widget.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<CartVM>.reactive(viewModelBuilder: () {
      return CartVM();
    }, onViewModelReady: (model) {
      model.onInitPage(context);
    }, onDispose: (model) {
      model.timerData.cancel();
    }, builder: (context, model, child) {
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
                      color:
                          isDarkTheme(context) ? Colors.white : Colors.black87,
                    ),
                  ),
                  SizedBox(
                    width: margin8,
                  ),
                  Text(
                    'Keranjang',
                    style: mainBodyFont(context, type: FontBodyType.body1)
                        .copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            Expanded(
                child: BlocBuilder<CartCubit, CartState>(
                    bloc: BlocProvider.of<CartCubit>(context),
                    builder: (context, state) {
                      if (state is CartLoading) {
                        return Center(
                          child: CircularProgressIndicator(
                            color: Theme.of(context).primaryColor,
                          ),
                        );
                      } else if (state is CartLoaded) {
                        if (state.data.isEmpty) {
                          return const NoDataWidget();
                        }

                        return Column(
                          children: [
                            Expanded(
                              child: ListView(
                                padding: EdgeInsets.zero,
                                children:
                                    List.generate(state.data.length, (index) {
                                  return Container(
                                    padding: EdgeInsets.only(
                                        left: margin8,
                                        right: margin16,
                                        top: index == 0 ? 0 : margin8,
                                        bottom: margin16),
                                    decoration: BoxDecoration(
                                        border: Border(
                                            bottom: BorderSide(
                                                width: 4,
                                                color: isDarkTheme(context)
                                                    ? Colors.white12
                                                    : Colors.black12))),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            Checkbox(
                                                value: model.statusGroupingCart(
                                                    state.data[index]),
                                                activeColor: Theme.of(context)
                                                    .primaryColor,
                                                shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            4)),
                                                onChanged: (value) {
                                                  model.onChangeGroupingData(
                                                      context,
                                                      value: value!,
                                                      index: index,
                                                      data: state.data);
                                                }),
                                            Expanded(
                                                child: Text(
                                              state.data[index].user.name,
                                              style: mainBodyFont(context)
                                                  .copyWith(
                                                      fontWeight:
                                                          FontWeight.bold),
                                            ))
                                          ],
                                        ),
                                        Column(
                                          children: List.generate(
                                              state.data[index].data.length,
                                              (index2) {
                                            CartModel data =
                                                state.data[index].data[index2];

                                            return Container(
                                              padding: EdgeInsets.only(
                                                  top: index2 == 0
                                                      ? 0
                                                      : margin16,
                                                  bottom: index2 ==
                                                          state.data[index].data
                                                                  .length -
                                                              1
                                                      ? 0
                                                      : margin16),
                                              decoration: BoxDecoration(
                                                  border: Border(
                                                      bottom: BorderSide(
                                                          color: index2 ==
                                                                  state
                                                                          .data[
                                                                              index]
                                                                          .data
                                                                          .length -
                                                                      1
                                                              ? Colors
                                                                  .transparent
                                                              : isDarkTheme(
                                                                      context)
                                                                  ? Colors
                                                                      .white12
                                                                  : Colors
                                                                      .black12))),
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Checkbox(
                                                      activeColor:
                                                          Theme.of(context)
                                                              .primaryColor,
                                                      value: data.isCheck,
                                                      shape:
                                                          RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          4)),
                                                      onChanged: (value) {
                                                        model.onChangeDataCheck(
                                                            context,
                                                            data: state.data,
                                                            index: index2,
                                                            indexGrouping:
                                                                index,
                                                            value: value!);
                                                      }),
                                                  Container(
                                                    width: 65,
                                                    height: 65,
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8),
                                                        color:
                                                            isDarkTheme(context)
                                                                ? Colors.white12
                                                                : Colors
                                                                    .black12,
                                                        image: DecorationImage(
                                                            fit: BoxFit.cover,
                                                            image: NetworkImage(
                                                                "$baseUrlStorage/${data.data.thumbnailUrl}"))),
                                                  ),
                                                  SizedBox(
                                                    width: margin8,
                                                  ),
                                                  Expanded(
                                                      child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      SizedBox(
                                                        height: margin8,
                                                      ),
                                                      Text(
                                                        data.data.name,
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: mainBodyFont(
                                                            context,
                                                            type: FontBodyType
                                                                .body5,
                                                            textOpacity: 0.54),
                                                      ),
                                                      Text(
                                                        moneyChanger(
                                                            data.data.price),
                                                        style: mainBodyFont(
                                                                context)
                                                            .copyWith(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                      ),
                                                      SizedBox(
                                                        height: margin16,
                                                      ),
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Row(
                                                            children: [
                                                              GestureDetector(
                                                                onTap: () {
                                                                  model.onDelete(
                                                                      context,
                                                                      data.id);
                                                                },
                                                                child:
                                                                    Container(
                                                                  width: 30,
                                                                  height: 30,
                                                                  decoration: BoxDecoration(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              8),
                                                                      color: Colors
                                                                          .red),
                                                                  alignment:
                                                                      Alignment
                                                                          .center,
                                                                  child:
                                                                      const Icon(
                                                                    Icons
                                                                        .delete,
                                                                    color: Colors
                                                                        .white,
                                                                    size: 16,
                                                                  ),
                                                                ),
                                                              )
                                                            ],
                                                          ),
                                                          Container(
                                                            padding:
                                                                EdgeInsets.all(
                                                                    margin4),
                                                            decoration: BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            10),
                                                                border: Border.all(
                                                                    color: isDarkTheme(
                                                                            context)
                                                                        ? Colors
                                                                            .white30
                                                                        : Colors
                                                                            .black38)),
                                                            child: Row(
                                                              children: [
                                                                GestureDetector(
                                                                  onTap: () {
                                                                    if (data.qty >
                                                                        1) {
                                                                      model.onUpdateQty(
                                                                          context,
                                                                          value: data.qty -
                                                                              1,
                                                                          indexGrouping:
                                                                              index,
                                                                          index:
                                                                              index2,
                                                                          data:
                                                                              state.data);
                                                                    }
                                                                  },
                                                                  child: Icon(
                                                                    Icons
                                                                        .remove,
                                                                    size: 18,
                                                                    color: data.qty ==
                                                                            1
                                                                        ? Colors
                                                                            .grey
                                                                        : isDarkTheme(context)
                                                                            ? Colors.white
                                                                            : Colors.black87,
                                                                  ),
                                                                ),
                                                                Container(
                                                                  margin: EdgeInsets
                                                                      .symmetric(
                                                                          horizontal:
                                                                              margin16),
                                                                  child: Text(
                                                                    data.qty
                                                                        .toString(),
                                                                    style: mainBodyFont(
                                                                        context),
                                                                  ),
                                                                ),
                                                                GestureDetector(
                                                                  onTap: () {
                                                                    model.onUpdateQty(
                                                                        context,
                                                                        value:
                                                                            data.qty +
                                                                                1,
                                                                        indexGrouping:
                                                                            index,
                                                                        index:
                                                                            index2,
                                                                        data: state
                                                                            .data);
                                                                  },
                                                                  child: Icon(
                                                                    Icons.add,
                                                                    size: 18,
                                                                    color: isDarkTheme(
                                                                            context)
                                                                        ? Colors
                                                                            .white
                                                                        : Colors
                                                                            .black87,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          )
                                                        ],
                                                      )
                                                    ],
                                                  ))
                                                ],
                                              ),
                                            );
                                          }),
                                        )
                                      ],
                                    ),
                                  );
                                }),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(
                                  top: margin8,
                                  left: margin8,
                                  right: margin16,
                                  bottom: margin16 +
                                      MediaQuery.of(context).padding.bottom),
                              decoration: BoxDecoration(
                                  border: Border(
                                      top: BorderSide(
                                          color: isDarkTheme(context)
                                              ? Colors.white12
                                              : Colors.black12))),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                      child: Row(
                                    children: [
                                      Checkbox(
                                        activeColor:
                                            Theme.of(context).primaryColor,
                                        value: model
                                            .statusAllGroupingCart(state.data),
                                        onChanged: (value) {
                                          model.onChangeAllGroupingData(
                                              context, value!, state.data);
                                        },
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(4)),
                                      ),
                                      Text('Semua Produk',
                                          style: mainBodyFont(context,
                                              type: FontBodyType.body5))
                                    ],
                                  )),
                                  SizedBox(
                                    width: margin8,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      model.onContinue(
                                        context,
                                      );
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: margin24 / 2,
                                          horizontal: margin24),
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          gradient: const LinearGradient(
                                              colors: [
                                                Color(0xff004643),
                                                Color(0xff0C1618),
                                              ],
                                              begin: Alignment.topLeft,
                                              end: Alignment.bottomRight)),
                                      child: Text(
                                        'Beli (${moneyChanger(BlocProvider.of<CartCubit>(context).getTotalChecked())})',
                                        style: mainBody5.copyWith(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        );
                      } else {
                        return FailedDataWidget(
                          onRetry: () {
                            BlocProvider.of<CartCubit>(context)
                                .onLoadCart(context);
                          },
                        );
                      }
                    })),
          ],
        ),
      ));
    });
  }
}
