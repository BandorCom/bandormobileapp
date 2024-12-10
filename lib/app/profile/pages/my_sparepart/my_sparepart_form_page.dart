import 'package:bandar_motor/app/home/viewmodel/beranda_vm.dart';
import 'package:bandar_motor/app/profile/viewmodel/my_sparepart_form_vm.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/models/sparepart_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:bandar_motor/shared/widgets/custom_textfield.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:bandar_motor/shared/widgets/title_with_widget.dart';
import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class MySparepartFormPage extends StatelessWidget {
  final SparepartModel data;
  final CategoryTypeEnum type;
  const MySparepartFormPage(
      {super.key, required this.data, required this.type});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MySparepartFormVM>.reactive(viewModelBuilder: () {
      return MySparepartFormVM();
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
                      type == CategoryTypeEnum.sparepart
                          ? 'Update Informasi Suku Cadang'
                          : 'Update Informasi Apparel',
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
                Languages.of(context).productDetail,
                style: mainBodyFont(context, type: FontBodyType.body3)
                    .copyWith(fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: margin16,
              ),
              TitleWithWidget(
                title: Languages.of(context).name,
                validation: model.nameValidation,
                isRequired: true,
                child: CustomTextfield(
                  controller: model.nameController,
                  hintText: 'Nama Sparepart',
                  onChanged: (value) {
                    model.onNameValidation(context, value);
                  },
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
                  model.onSubmit(context, id: data.slug, type: type);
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
