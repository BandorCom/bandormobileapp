import 'package:bandar_motor/app/home/pages/beranda/beranda_apparel_section.dart';
import 'package:bandar_motor/app/home/pages/beranda/beranda_product_section.dart';
import 'package:bandar_motor/app/home/pages/beranda/beranda_sparepart_section.dart';
import 'package:bandar_motor/app/home/viewmodel/home_vm.dart';
import 'package:bandar_motor/app/home/widgets/location_picker_widget.dart';
import 'package:bandar_motor/app/product/cubits/product_cubit.dart';
import 'package:bandar_motor/app/product/cubits/sparepart_cubit.dart';
import 'package:bandar_motor/app/product/product_filter_model.dart';
import 'package:bandar_motor/shared/cubits/const/const_helper.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/languages/language_provider.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:stacked/stacked.dart';

enum CategoryTypeEnum { bike, sparepart, apparel }

class BerandaVM extends BaseViewModel {
  ScrollController scrollController = ScrollController();

  ProductCubit productCubit = ProductCubit();
  ProductCubit categoryCubit = ProductCubit();

  SparepartCubit sparepartCubit = SparepartCubit();
  SparepartCubit apparelCubit = SparepartCubit();

  CategoryTypeEnum selectedCategory = CategoryTypeEnum.bike;

  ProductFilterModel filterData = ProductFilterModel();

  LanguageProvider languageProvider = LanguageProvider();
  String? selectedLanguage;

  String? selectedProvinceId;
  String? selectedCityId;
  FetchCubit provinceCubit = FetchCubit();
  FetchCubit cityCubit = FetchCubit();

  int selectedFiltersparepart = 0;
  int selectedFilterApparel = 0;

  List<String> dataFilterSparepart = ['Semua', 'Baru', 'Bekas'];

  onChangeFilterSparepart(int index) {
    selectedFiltersparepart = index;
    notifyListeners();
  }

  onChangeFilterApparel(int index) {
    selectedFilterApparel = index;
    notifyListeners();
  }

  onTapLocation(BuildContext context) async {
    List<List<String?>?>? result = await showModalBottomSheet(
        context: context,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.85,
            minHeight: MediaQuery.of(context).size.height * 0.85),
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) {
          return const LocationPickerWidget();
        });

    if (result != null) {
      if (result[0] == null && result[1] == null) {
        selectedProvinceId = null;
        selectedCityId = null;
        filterData.provinsi = null;
        filterData.city = null;
        notifyListeners();
        if (context.mounted) {
          onLoadProductData(context);
        }
      } else {
        FetchState stateProvince = provinceCubit.state;
        if (stateProvince is! ProvinceLoaded) {
          if (context.mounted) {
            provinceCubit.onLoadProvince(context);
          }
        }

        filterData.provinsi = result[0]![0];
        selectedProvinceId = result[0]![1];
        notifyListeners();

        if (result[1] != null && context.mounted) {
          cityCubit.onLoadCity(context, selectedProvinceId!);
          filterData.city = result[1]![0];
          selectedCityId = result[1]![1];
          notifyListeners();

          if (context.mounted) {
            onLoadProductData(context);
          }
        } else {
          filterData.city = null;
          selectedCityId = null;
          notifyListeners();
          if (context.mounted) {
            onLoadProductData(context);
          }
        }
      }
    }
  }

  Widget getLocationWidget(BuildContext context) {
    if (selectedProvinceId != null) {
      return BlocBuilder<FetchCubit, FetchState>(
          bloc: provinceCubit,
          builder: (context, state) {
            if (state is ProvinceLoaded) {
              if (selectedCityId != null) {
                return BlocBuilder<FetchCubit, FetchState>(
                    bloc: cityCubit,
                    builder: (context, stateCity) {
                      if (stateCity is CityLoaded) {
                        return Text(
                          stateCity.data[selectedCityId],
                          style:
                              mainBodyFont(context, type: FontBodyType.body5),
                        );
                      } else if (stateCity is FetchLoading) {
                        return SizedBox(
                          width: 25,
                          height: 25,
                          child: CircularProgressIndicator(
                            color: Theme.of(context).primaryColor,
                          ),
                        );
                      } else {
                        return Container();
                      }
                    });
              } else {
                return Text(
                  state.data[selectedProvinceId],
                  style: mainBodyFont(context, type: FontBodyType.body5),
                );
              }
            } else if (state is FetchLoading) {
              return SizedBox(
                width: 25,
                height: 25,
                child: CircularProgressIndicator(
                  color: Theme.of(context).primaryColor,
                ),
              );
            } else {
              return Container();
            }
          });
    }

    return Text(
      Languages.of(context).allLocation,
      style: mainBodyFont(context, type: FontBodyType.body5),
    );
  }

  onInit(BuildContext context) async {
    // AuthState state = BlocProvider.of<AuthCubit>(context).state;

    // if (state is AuthLoaded) {
    //   productCubit.emit(ProductLoading());
    //   if (state.data.provinceCode != null) {
    //     provinceCubit.onLoadProvince(context, onDataReady: (dataProvince) {
    //       for (var i = 0; i < dataProvince.keys.toList().length; i++) {
    //         if (state.data.provinceCode == dataProvince.keys.toList()[i]) {
    //           filterData.provinsi = dataProvince[dataProvince.keys.toList()[i]];
    //         }

    //         if (state.data.cityCode == null) {
    //           onLoadProductData(context);
    //         }
    //       }
    //     });

    //     selectedProvinceId = state.data.provinceCode;
    //     notifyListeners();
    //     cityCubit.onLoadCity(context, state.data.provinceCode!,
    //         onDataReady: (dataCity) {
    //       if (state.data.cityCode != null) {
    //         selectedCityId = state.data.cityCode;
    //         notifyListeners();
    //         for (var i = 0; i < dataCity.keys.toList().length; i++) {
    //           if (state.data.cityCode == dataCity.keys.toList()[i]) {
    //             filterData.city = dataCity[dataCity.keys.toList()[i]];
    //           }
    //         }

    //         onLoadProductData(context);
    //       }
    //     });
    //   } else {
    //     onLoadProductData(context);
    //   }
    // } else {
    //   onLoadProductData(context);
    // }
    onLoadProductData(context);

    selectedLanguage = await languageProvider.languagePreferences.getLanguage();
    notifyListeners();
  }

  onChangeLanguage(BuildContext context, String value) {
    selectedLanguage = value;
    final languageChange =
        Provider.of<LanguageProvider>(context, listen: false);
    languageChange.language = value;

    notifyListeners();
  }

  onChangeCategory(
      BuildContext context, CategoryTypeEnum value, HomeVM homeModel) {
    if (value != selectedCategory) {
      if (value == CategoryTypeEnum.bike) {
        onLoadProductData(context);
      } else if (value == CategoryTypeEnum.sparepart) {
        sparepartCubit.onLoadSparepart(context,
            categoryId: ConstHelper.sparepartId);
      } else {
        apparelCubit.onLoadSparepart(context,
            categoryId: ConstHelper.apparelId);
      }
    }

    selectedCategory = value;
    homeModel.onChangeCategoryBeranda(value);
    notifyListeners();
  }

  onLoadProductData(BuildContext context) {
    productCubit.onLoadProduct(context, filter: filterData);
  }

  Widget getDataSection() {
    if (selectedCategory == CategoryTypeEnum.bike) {
      return BerandaProductSection(model: this);
    } else if (selectedCategory == CategoryTypeEnum.sparepart) {
      return BerandaSparepartSection(model: this);
    } else if (selectedCategory == CategoryTypeEnum.apparel) {
      return BerandaApparelSection(
        model: this,
      );
    }

    return Container();
  }

  List<String> getCategoryTitle(BuildContext context) {
    return [
      Languages.of(context).bikeCategory,
      Languages.of(context).sparepartCategory,
      Languages.of(context).apparel,
    ];
  }

  List<CategoryTypeEnum> getCategoryType() {
    return [
      CategoryTypeEnum.bike,
      CategoryTypeEnum.sparepart,
      CategoryTypeEnum.apparel,
    ];
  }
}
