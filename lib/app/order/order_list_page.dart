import 'package:bandar_motor/app/order/order_list_vm.dart';
import 'package:bandar_motor/app/order/seller_order_detail_page.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/seller_order_cubit.dart';
import 'package:bandar_motor/shared/functions/currency_formater.dart';
import 'package:bandar_motor/shared/functions/date_helper.dart';
import 'package:bandar_motor/shared/models/order_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/failed_data_widget.dart';
import 'package:bandar_motor/shared/widgets/no_data_widget.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class OrderListPage extends StatelessWidget {
  const OrderListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<OrderListVM>.reactive(viewModelBuilder: () {
      return OrderListVM();
    }, onViewModelReady: (model) {
      model.onChangeIndex(context, 0);
    }, builder: (context, model, child) {
      return StatusbarWidget(
          child: Scaffold(
        body: DefaultTabController(
          length: 4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: margin16 + MediaQuery.of(context).padding.top,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: margin16),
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
                      height: margin8,
                    ),
                    Text(
                      'Pesanan Produk',
                      style: mainBodyFont(context, type: FontBodyType.body3)
                          .copyWith(fontWeight: FontWeight.bold),
                    )
                  ],
                ),
              ),
              TabBar(
                  isScrollable: true,
                  onTap: (value) {
                    model.onChangeIndex(context, value);
                  },
                  labelColor: Theme.of(context).primaryColor,
                  indicatorColor: Theme.of(context).primaryColor,
                  dividerColor:
                      isDarkTheme(context) ? Colors.white12 : Colors.black12,
                  tabAlignment: TabAlignment.start,
                  tabs: [
                    Container(
                      padding: EdgeInsets.symmetric(vertical: margin16),
                      child: const Text('Menunggu Pembayaran'),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(vertical: margin16),
                      child: const Text('Disiapkan'),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(vertical: margin16),
                      child: const Text('Dikirim'),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(vertical: margin16),
                      child: const Text('Selesai'),
                    )
                  ]),
              Expanded(
                  child: BlocBuilder<SellerOrderCubit, FetchState>(
                      bloc: model.orderCubit,
                      builder: (context, state) {
                        if (state is FetchLoading) {
                          return Center(
                            child: CircularProgressIndicator(
                              color: Theme.of(context).primaryColor,
                            ),
                          );
                        } else if (state is SellerOrderLoaded) {
                          if (state.data.isEmpty) {
                            return const NoDataWidget();
                          }

                          return ListView(
                            padding: EdgeInsets.zero,
                            children: [
                              Column(
                                children:
                                    List.generate(state.data.length, (index) {
                                  OrderModel data = state.data[index];

                                  return Container(
                                    padding: EdgeInsets.all(margin16),
                                    decoration: BoxDecoration(
                                        border: Border(
                                            bottom: BorderSide(
                                                color: isDarkTheme(context)
                                                    ? Colors.white12
                                                    : Colors.black12))),
                                    width: double.infinity,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          data.orderNumber,
                                          style: mainBodyFont(context).copyWith(
                                              fontWeight: FontWeight.bold),
                                        ),
                                        SizedBox(
                                          height: margin4,
                                        ),
                                        Text(
                                          '${dateToReadable(data.createdAt.substring(0, 10))} ${data.createdAt.substring(11, 19)}',
                                          style: mainBodyFont(context,
                                              type: FontBodyType.body5,
                                              textOpacity: 0.54),
                                        ),
                                        data.data.isEmpty
                                            ? Container()
                                            : Container(
                                                margin: EdgeInsets.only(
                                                    top: margin8),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                        child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          data.data[0].name,
                                                          style: mainBodyFont(
                                                                  context,
                                                                  type:
                                                                      FontBodyType
                                                                          .body5)
                                                              .copyWith(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold),
                                                        )
                                                      ],
                                                    ))
                                                  ],
                                                ),
                                              ),
                                        data.data.length > 1
                                            ? Container(
                                                margin: EdgeInsets.only(
                                                    top: margin4),
                                                child: Text(
                                                  '+${data.data.length - 1} Barang Lagi',
                                                  style: mainBodyFont(context,
                                                      type: FontBodyType.body5),
                                                ),
                                              )
                                            : Container(),
                                        SizedBox(
                                          height: margin16,
                                        ),
                                        Row(
                                          children: [
                                            Expanded(
                                                child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Total Transaksi',
                                                  style: mainBodyFont(context,
                                                      type: FontBodyType.body5,
                                                      textOpacity: 0.54),
                                                ),
                                                Text(
                                                  moneyChanger(data.totalPrice),
                                                  style: mainBodyFont(context,
                                                          type: FontBodyType
                                                              .body5)
                                                      .copyWith(
                                                          fontWeight:
                                                              FontWeight.bold),
                                                )
                                              ],
                                            )),
                                            SizedBox(
                                              width: margin8,
                                            ),
                                            GestureDetector(
                                              onTap: () {
                                                Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (_) =>
                                                            SellerOrderDetailPage(
                                                              id: data.id,
                                                            )));
                                              },
                                              child: Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical: margin8,
                                                    horizontal: margin24),
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    color: Theme.of(context)
                                                        .primaryColor),
                                                child: Text(
                                                  'Detail',
                                                  style: mainBody5.copyWith(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.white),
                                                ),
                                              ),
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  );
                                }),
                              ),
                            ],
                          );
                        } else {
                          return FailedDataWidget(onRetry: () {});
                        }
                      }))
            ],
          ),
        ),
      ));
    });
  }
}
