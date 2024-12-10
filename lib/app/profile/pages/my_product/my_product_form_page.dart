import 'package:bandar_motor/app/product/cubits/product_cubit.dart';
import 'package:bandar_motor/app/product/cubits/product_state.dart';
import 'package:bandar_motor/app/profile/viewmodel/my_product_form_vm.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/models/product_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:bandar_motor/shared/widgets/custom_dropdown.dart';
import 'package:bandar_motor/shared/widgets/custom_textfield.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:bandar_motor/shared/widgets/title_with_widget.dart';
import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class MyProductFormPage extends StatelessWidget {
  final ProductModel data;
  const MyProductFormPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MyProductFormVM>.reactive(viewModelBuilder: () {
      return MyProductFormVM();
    }, onViewModelReady: (model) {
      model.onInitData(context, data);
    }, builder: (context, model, child) {
      return StatusbarWidget(
        child: Scaffold(
          body: ListView(
            padding: EdgeInsets.symmetric(horizontal: margin16),
            children: [
              Container(
                margin: EdgeInsets.only(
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
                      Languages.of(context).updateProductInformation,
                      style: mainBodyFont(context, type: FontBodyType.body1)
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: margin32,
              ),
              Text(
                Languages.of(context).productIdentity,
                style: mainBodyFont(context, type: FontBodyType.body3)
                    .copyWith(fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: margin16,
              ),
              TitleWithWidget(
                title: Languages.of(context).category,
                isRequired: true,
                validation: model.subcategoryValidation,
                child: BlocBuilder<ProductCubit, ProductState>(
                    bloc: model.subCategoryCubit,
                    builder: (context, state) {
                      if (state is ProductSubCategoryLoaded) {
                        return CustomDropdown(
                          hintText: Languages.of(context).category,
                          data: model.selectedSubcategory?.name,
                          onTap: () {
                            model.onSubCategoryPick(context, state.data);
                          },
                        );
                      } else if (state is ProductLoading) {
                        return SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: Theme.of(context).primaryColor,
                          ),
                        );
                      } else {
                        return Container();
                      }
                    }),
              ),
              SizedBox(
                height: margin24,
              ),
              TitleWithWidget(
                title: Languages.of(context).merk,
                isRequired: true,
                validation: model.merkValidation,
                child: BlocBuilder<FetchCubit, FetchState>(
                    bloc: model.merkCubit,
                    builder: (context, state) {
                      if (state is MerkLoaded) {
                        return CustomDropdown(
                          hintText: Languages.of(context).merk,
                          data: model.selectedMerk?.name,
                          onTap: () {
                            model.onMerkPick(context, state.data);
                          },
                        );
                      } else if (state is FetchLoading) {
                        return SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: Theme.of(context).primaryColor,
                          ),
                        );
                      } else {
                        return Container();
                      }
                    }),
              ),
              SizedBox(
                height: margin24,
              ),
              TitleWithWidget(
                title: Languages.of(context).productType,
                validation: model.typeValidation,
                isRequired: true,
                child: BlocBuilder<FetchCubit, FetchState>(
                    bloc: model.typeCubit,
                    builder: (context, state) {
                      if (state is TypeModelLoaded) {
                        return CustomDropdown(
                          hintText: Languages.of(context).productType,
                          data: model.selectedType?.name,
                          onTap: () {
                            model.onTypePick(context, state.data);
                          },
                        );
                      } else if (state is FetchLoading) {
                        return SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: Theme.of(context).primaryColor,
                          ),
                        );
                      } else {
                        return Container();
                      }
                    }),
              ),
              SizedBox(
                height: margin32,
              ),
              Text(
                Languages.of(context).productDetail,
                style: mainBodyFont(context, type: FontBodyType.body3)
                    .copyWith(fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: margin16,
              ),
              TitleWithWidget(
                title: Languages.of(context).year,
                isRequired: true,
                validation: model.yearValidation,
                child: CustomDropdown(
                  hintText: Languages.of(context).year,
                  onTap: () {
                    model.onYearPick(context);
                  },
                  data: model.selectedYear?.toString(),
                ),
              ),
              SizedBox(
                height: margin24,
              ),
              TitleWithWidget(
                title: Languages.of(context).condition,
                child: Row(
                  children: [
                    Expanded(
                        child: GestureDetector(
                      onTap: () {
                        model.onChangeNew(true);
                      },
                      child: Container(
                          padding: EdgeInsets.symmetric(vertical: margin24 / 2),
                          decoration: BoxDecoration(
                              color: model.isNew
                                  ? Theme.of(context).primaryColor
                                  : Colors.transparent,
                              border: Border.all(
                                  color: model.isNew
                                      ? Theme.of(context).primaryColor
                                      : isDarkTheme(context)
                                          ? Colors.white38
                                          : Colors.black38),
                              borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(8),
                                  bottomLeft: Radius.circular(8))),
                          alignment: Alignment.center,
                          child: Text(
                            Languages.of(context).newLabel,
                            style: mainBodyFont(context).copyWith(
                                color: model.isNew
                                    ? Colors.white
                                    : isDarkTheme(context)
                                        ? Colors.white54
                                        : Colors.black54),
                          )),
                    )),
                    Expanded(
                        child: GestureDetector(
                      onTap: () {
                        model.onChangeNew(false);
                      },
                      child: Container(
                          padding: EdgeInsets.symmetric(vertical: margin24 / 2),
                          decoration: BoxDecoration(
                              color: !model.isNew
                                  ? Theme.of(context).primaryColor
                                  : Colors.transparent,
                              border: Border.all(
                                  color: !model.isNew
                                      ? Theme.of(context).primaryColor
                                      : isDarkTheme(context)
                                          ? Colors.white38
                                          : Colors.black38),
                              borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(8),
                                  bottomRight: Radius.circular(8))),
                          alignment: Alignment.center,
                          child: Text(
                            Languages.of(context).usedLabel,
                            style: mainBodyFont(context).copyWith(
                                color: !model.isNew
                                    ? Colors.white
                                    : isDarkTheme(context)
                                        ? Colors.white54
                                        : Colors.black54),
                          )),
                    )),
                  ],
                ),
              ),
              SizedBox(
                height: margin24,
              ),
              TitleWithWidget(
                title: Languages.of(context).odometer,
                validation: model.odometerValidation,
                isRequired: true,
                child: CustomTextfield(
                  hintText: Languages.of(context).odometer,
                  controller: model.odometerController,
                  onChanged: (value) {
                    model.onOdometerValidation(context, value);
                  },
                  inputFormatters: [
                    CurrencyTextInputFormatter.currency(
                        locale: 'id', decimalDigits: 0, symbol: '')
                  ],
                ),
              ),
              SizedBox(
                height: margin24,
              ),
              TitleWithWidget(
                  title: Languages.of(context).color,
                  isRequired: true,
                  validation: model.colorValidation,
                  child: BlocBuilder<FetchCubit, FetchState>(
                      bloc: model.colorCubit,
                      builder: (context, colorState) {
                        if (colorState is ColorLoaded) {
                          return CustomDropdown(
                            data: model.selectedColor?.name,
                            onTap: () {
                              model.onPickColor(context, colorState.data);
                            },
                            hintText: Languages.of(context).color,
                          );
                        } else if (colorState is FetchLoading) {
                          return SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              color: Theme.of(context).primaryColor,
                            ),
                          );
                        } else {
                          return Container();
                        }
                      })),
              SizedBox(
                height: margin24,
              ),
              TitleWithWidget(
                title: Languages.of(context).price,
                isRequired: true,
                validation: model.priceValidation,
                child: CustomTextfield(
                  hintText: Languages.of(context).price,
                  controller: model.priceController,
                  onChanged: (value) {
                    model.onPriceValidation(context, value);
                  },
                  inputFormatters: [
                    CurrencyTextInputFormatter.currency(
                        locale: 'id', decimalDigits: 0, symbol: '')
                  ],
                ),
              ),
              SizedBox(
                height: margin24,
              ),
              TitleWithWidget(
                title: Languages.of(context).desc,
                validation: model.descValidation,
                isRequired: true,
                child: CustomTextfield(
                  maxLines: 4,
                  controller: model.descController,
                  hintText: Languages.of(context).writeSomething,
                  onChanged: (value) {
                    model.onDescValidation(context, value);
                  },
                ),
              ),
              SizedBox(
                height: margin32,
              ),
              CustomButton(
                title: Languages.of(context).save,
                onTap: () {
                  model.onSubmit(
                    context,
                    id: data.slug,
                  );
                },
              ),
              SizedBox(
                height: margin32,
              )
            ],
          ),
        ),
      );
    });
  }
}
