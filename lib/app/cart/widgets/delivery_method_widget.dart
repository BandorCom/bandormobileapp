import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/functions/currency_formater.dart';
import 'package:bandar_motor/shared/models/courier_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeliveryMethodWidget extends StatelessWidget {
  final FetchCubit courierCubit;
  const DeliveryMethodWidget({super.key, required this.courierCubit});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(margin16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Metode Pengiriman',
                style: mainBodyFont(context, type: FontBodyType.body3)
                    .copyWith(fontWeight: FontWeight.bold),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(
                  Icons.close,
                  color: isDarkTheme(context) ? Colors.white54 : Colors.black54,
                ),
              )
            ],
          ),
        ),
        Expanded(
            child: BlocBuilder<FetchCubit, FetchState>(
                bloc: courierCubit,
                builder: (context, state) {
                  if (state is FetchLoading) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: Theme.of(context).primaryColor,
                      ),
                    );
                  } else if (state is CourierDataLoaded) {
                    return ListView(
                      padding: EdgeInsets.zero,
                      children: List.generate(state.data.length, (index) {
                        return Container(
                            decoration: BoxDecoration(
                                border: Border(
                                    bottom: BorderSide(
                                        color: isDarkTheme(context)
                                            ? Colors.white12
                                            : Colors.black12))),
                            child: Theme(
                              data: ThemeData()
                                  .copyWith(dividerColor: Colors.transparent),
                              child: ExpansionTile(
                                childrenPadding:
                                    EdgeInsets.symmetric(horizontal: margin16),
                                title: Text(
                                  state.data[index].courierName,
                                  style: mainBodyFont(context,
                                          type: FontBodyType.body4)
                                      .copyWith(fontWeight: FontWeight.bold),
                                ),
                                children: [
                                  Column(
                                    children: List.generate(
                                        state.data[index].data.length,
                                        (index2) {
                                      CourierModel data =
                                          state.data[index].data[index2];
                                      return GestureDetector(
                                        onTap: () {
                                          Navigator.pop(context, data);
                                        },
                                        child: Container(
                                          margin:
                                              EdgeInsets.only(bottom: margin8),
                                          padding: EdgeInsets.symmetric(
                                              vertical: margin8,
                                              horizontal: margin16),
                                          decoration: BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              border: Border.all(
                                                  color: isDarkTheme(context)
                                                      ? Colors.white24
                                                      : Colors.black26)),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                  child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    data.serviceName,
                                                    style:
                                                        mainBodyFont(context),
                                                  ),
                                                  Text(
                                                    '${data.shipmentDuration} ${data.shipmentDurationUnit}',
                                                    style: mainBodyFont(context,
                                                        type:
                                                            FontBodyType.body5,
                                                        textOpacity: 0.54),
                                                  )
                                                ],
                                              )),
                                              SizedBox(
                                                width: margin8,
                                              ),
                                              Text(
                                                moneyChanger(data.price),
                                                style: mainBody4.copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    color: Theme.of(context)
                                                        .primaryColor),
                                              )
                                            ],
                                          ),
                                        ),
                                      );
                                    }),
                                  )
                                ],
                              ),
                            ));
                      }),
                    );
                  } else {
                    return Container();
                  }
                }))
      ],
    );
  }
}
