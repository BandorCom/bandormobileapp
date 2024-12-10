import 'package:bandar_motor/app/profile/viewmodel/bank_form_vm.dart';
import 'package:bandar_motor/shared/models/bank_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:bandar_motor/shared/widgets/custom_textfield.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:bandar_motor/shared/widgets/title_with_widget.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class BankFormPage extends StatelessWidget {
  final BankModel? data;
  const BankFormPage({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<BankFormVM>.reactive(viewModelBuilder: () {
      return BankFormVM();
    }, onViewModelReady: (model) {
      model.onInit(data);
    }, builder: (context, model, child) {
      return StatusbarWidget(
          child: Scaffold(
              body: ListView(
                  padding: EdgeInsets.symmetric(horizontal: margin16),
                  children: [
            SizedBox(
              height: margin24 + MediaQuery.of(context).padding.top,
            ),
            Container(
              alignment: Alignment.centerLeft,
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(
                  Icons.arrow_back,
                  color: isDarkTheme(context) ? Colors.white : Colors.black87,
                ),
              ),
            ),
            SizedBox(
              height: margin8,
            ),
            Text(
              'Rekening Bank Saya',
              style: mainBodyFont(context, type: FontBodyType.body1)
                  .copyWith(fontWeight: FontWeight.bold),
            ),
            Text(
              'Silahkan mengisi form dibawah ini\nuntuk menyimpan data rekening bank',
              style: mainBodyFont(context,
                  type: FontBodyType.body5, textOpacity: 0.54),
            ),
            SizedBox(
              height: margin24,
            ),
            TitleWithWidget(
              title: 'Nama Bank',
              isRequired: true,
              validation: model.bankNameValidation,
              child: CustomTextfield(
                controller: model.bankNameController,
                onChanged: (value) {
                  model.onChangeBankName(value);
                },
                hintText: 'Contoh : BCA, BNI, Mandiri',
              ),
            ),
            SizedBox(
              height: margin24,
            ),
            TitleWithWidget(
              title: 'Nomor Rekening',
              validation: model.numberValidation,
              isRequired: true,
              child: CustomTextfield(
                controller: model.numberController,
                onChanged: (value) {
                  model.onChangeAccountNumber(value);
                },
                hintText: 'Nomor Rekening',
              ),
            ),
            SizedBox(
              height: margin24,
            ),
            TitleWithWidget(
              title: 'Nama Pemilik Rekening',
              validation: model.nameValidation,
              isRequired: true,
              child: CustomTextfield(
                controller: model.nameController,
                onChanged: (value) {
                  model.onChangeName(value);
                },
                hintText: 'Nama Pemilik Rekening',
              ),
            ),
            SizedBox(
              height: margin32,
            ),
            CustomButton(
              onTap: () {
                model.onSubmit(context, data: data);
              },
              title: 'Simpan',
            ),
            SizedBox(
              height: margin32,
            )
          ])));
    });
  }
}
