import 'package:bandar_motor/app/product/product_form_vm.dart';
import 'package:bandar_motor/shared/cubits/const/const_helper.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:bandar_motor/shared/widgets/custom_dropdown.dart';
import 'package:bandar_motor/shared/widgets/custom_textfield.dart';
import 'package:bandar_motor/shared/widgets/title_with_widget.dart';
import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductFormDetailSection extends StatelessWidget {
  final ProductFormVM model;
  const ProductFormDetailSection({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        model.selectedIdCategory == ConstHelper.productId
            ? Column(
                children: [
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
                    title: Languages.of(context).odometer,
                    validation: model.odometerValidation,
                    isRequired: true,
                    child: CustomTextfield(
                      hintText: Languages.of(context).odometer,
                      maxLength: 9,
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
                ],
              )
            : Container(
                margin: EdgeInsets.only(bottom: margin24),
                child: TitleWithWidget(
                  title: Languages.of(context).title,
                  isRequired: true,
                  validation: model.nameValidation,
                  child: CustomTextfield(
                    hintText: Languages.of(context).title,
                    controller: model.nameController,
                    onChanged: (value) {
                      model.onNameValidation(context, value);
                    },
                  ),
                ),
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
          title: Languages.of(context).price,
          isRequired: true,
          validation: model.priceValidation,
          child: CustomTextfield(
            hintText: Languages.of(context).price,
            maxLength: 14,
            controller: model.priceController,
            keyboardType: TextInputType.number,
            prefixWidget: Center(
              widthFactor: 1,
              child: Text(
                'Rp',
                style: mainBody4.copyWith(
                    color:
                        isDarkTheme(context) ? Colors.white54 : Colors.black54),
              ),
            ),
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
            hintText: Languages.of(context).desc,
            onChanged: (value) {
              model.onDescValidation(context, value);
            },
          ),
        ),
        SizedBox(
          height: margin24,
        ),
        Row(
          children: [
            Checkbox(
              value: model.isAgree,
              onChanged: (value) {
                model.onChangeAgree(value!);
              },
              activeColor: Theme.of(context).primaryColor,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4)),
            ),
            Expanded(
                child: RichText(
              text: TextSpan(children: [
                TextSpan(
                    text: Languages.of(context).acceptPrivacyPolicy[0],
                    style: mainBodyFont(context,
                        textOpacity: 0.54, type: FontBodyType.body5)),
                TextSpan(
                    text: Languages.of(context).acceptPrivacyPolicy[1],
                    style: mainBody5.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor)),
                TextSpan(
                    text:
                        '${Languages.of(context).acceptPrivacyPolicy[2]}${model.selectedNameCategory ?? 'Produk'}',
                    style: mainBodyFont(context,
                        textOpacity: 0.54, type: FontBodyType.body5)),
              ]),
            )),
            SizedBox(
              width: margin16,
            ),
          ],
        ),
        model.agreeValidation == null
            ? Container()
            : Container(
                margin: EdgeInsets.only(top: margin8),
                child: Text(
                  model.agreeValidation!,
                  style: mainBody5.copyWith(color: Colors.red),
                ),
              ),
        SizedBox(
          height: margin32,
        ),
        CustomButton(
          title: Languages.of(context).save,
          onTap: () {
            model.onConfirmDetail(context);
          },
        ),
        SizedBox(
          height: margin32,
        ),
      ],
    );
  }
}
