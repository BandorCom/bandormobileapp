import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:bandar_motor/shared/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LocationPickerWidget extends StatefulWidget {
  const LocationPickerWidget({super.key});

  @override
  State<LocationPickerWidget> createState() => _LocationPickerWidgetState();
}

class _LocationPickerWidgetState extends State<LocationPickerWidget> {
  FetchCubit provinceCubit = FetchCubit();
  FetchCubit cityCubit = FetchCubit();
  String searchValue = '';

  String? provinceId;
  String? provinceName;

  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    provinceCubit.onLoadProvince(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: Column(
        children: [
          Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                  horizontal: margin16, vertical: margin24 / 2),
              decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.4),
                      blurRadius: 8,
                      offset: const Offset(1, -1), // Shadow position
                    ),
                  ],
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10)),
                  color: isDarkTheme(context) ? Colors.black87 : Colors.white),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Pilih Lokasi',
                      style: mainBodyFont(context, type: FontBodyType.body3)
                          .copyWith(fontSize: 14, fontWeight: FontWeight.bold)),
                  GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Icon(Icons.close,
                          color: isDarkTheme(context)
                              ? Colors.white
                              : Colors.black87))
                ],
              )),
          Container(
            color: isDarkTheme(context) ? Colors.black87 : Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: CustomTextfield(
                controller: searchController,
                onChanged: (value) {
                  setState(() {
                    searchValue = value;
                  });
                },
                prefixWidget: const Icon(Icons.search),
                hintText: 'Cari Lokasi..'),
          ),
          Expanded(
            child: Container(
              color: isDarkTheme(context) ? Colors.black87 : Colors.white,
              child: BlocBuilder<FetchCubit, FetchState>(
                  bloc: provinceCubit,
                  builder: (context, state) {
                    if (provinceId == null) {
                      if (state is ProvinceLoaded) {
                        Map<String, dynamic> dataFinal = {
                          '00': 'SEMUA PROVINSI'
                        };
                        dataFinal.addAll(state.data);

                        return ListView(
                          children: List.generate(
                              dataFinal.keys.toList().length, (index) {
                            bool isShow = false;

                            if (dataFinal[dataFinal.keys.toList()[index]]
                                .toLowerCase()
                                .contains(searchValue.toLowerCase())) {
                              isShow = true;
                            }

                            return !isShow
                                ? Container()
                                : GestureDetector(
                                    onTap: () {
                                      if (index == 0) {
                                        Navigator.pop(context, [null, null]);
                                      } else {
                                        cityCubit.onLoadCity(context,
                                            dataFinal.keys.toList()[index]);
                                        setState(() {
                                          provinceName = dataFinal[
                                              dataFinal.keys.toList()[index]];
                                          provinceId =
                                              dataFinal.keys.toList()[index];
                                        });
                                      }
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12, horizontal: 16),
                                      decoration: BoxDecoration(
                                          border: Border(
                                              bottom: BorderSide(
                                                  color: isDarkTheme(context)
                                                      ? Colors.white12
                                                      : Colors.black12))),
                                      child: Text(
                                        dataFinal[
                                            dataFinal.keys.toList()[index]],
                                        style: mainBodyFont(context,
                                                type: FontBodyType.body3)
                                            .copyWith(fontSize: 14),
                                      ),
                                    ),
                                  );
                          }),
                        );
                      } else if (state is FetchLoading) {
                        return Center(
                          child: CircularProgressIndicator(
                            color: Theme.of(context).primaryColor,
                          ),
                        );
                      } else {
                        return Container();
                      }
                    } else {
                      return BlocBuilder<FetchCubit, FetchState>(
                          bloc: cityCubit,
                          builder: (context, cityState) {
                            if (cityState is CityLoaded) {
                              Map<String, dynamic> dataFinal = {
                                '00': 'SEMUA KOTA'
                              };
                              dataFinal.addAll(cityState.data);

                              return ListView(
                                children: List.generate(
                                    dataFinal.keys.toList().length, (index) {
                                  bool isShow = false;

                                  if (dataFinal[dataFinal.keys.toList()[index]]
                                      .toLowerCase()
                                      .contains(searchValue.toLowerCase())) {
                                    isShow = true;
                                  }
                                  return !isShow
                                      ? Container()
                                      : GestureDetector(
                                          onTap: () {
                                            if (index == 0) {
                                              Navigator.pop(context, [
                                                [provinceName, provinceId],
                                                null
                                              ]);
                                            } else {
                                              Navigator.pop(context, [
                                                [provinceName, provinceId],
                                                [
                                                  dataFinal[dataFinal.keys
                                                          .toList()[index]]
                                                      .toString(),
                                                  dataFinal.keys.toList()[index]
                                                ]
                                              ]);
                                            }
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 12, horizontal: 16),
                                            decoration: BoxDecoration(
                                                border: Border(
                                                    bottom: BorderSide(
                                                        color:
                                                            isDarkTheme(context)
                                                                ? Colors.white12
                                                                : Colors
                                                                    .black12))),
                                            child: Text(
                                              dataFinal[dataFinal.keys
                                                  .toList()[index]],
                                              style: mainBodyFont(context,
                                                      type: FontBodyType.body3)
                                                  .copyWith(fontSize: 14),
                                            ),
                                          ),
                                        );
                                }),
                              );
                            } else if (cityState is FetchLoading) {
                              return Center(
                                child: CircularProgressIndicator(
                                  color: Theme.of(context).primaryColor,
                                ),
                              );
                            } else {
                              return Container();
                            }
                          });
                    }
                  }),
            ),
          ),
          provinceId == null
              ? Container()
              : Container(
                  color: isDarkTheme(context) ? Colors.black : Colors.white,
                  padding: EdgeInsets.all(margin16),
                  child: CustomButton(
                    onTap: () {
                      setState(() {
                        provinceId = null;
                        provinceName = null;
                      });
                    },
                    title: 'Kembali Pilih Provinsi',
                  ),
                ),
        ],
      ),
    );
  }
}
