import 'package:bandar_motor/app/profile/viewmodel/password_change_vm.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:bandar_motor/shared/widgets/custom_textfield.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:bandar_motor/shared/widgets/title_with_widget.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class PasswordChangePage extends StatelessWidget {
  final bool isChangePassword;
  const PasswordChangePage({super.key, this.isChangePassword = false});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<PasswordChangeVM>.reactive(
        viewModelBuilder: () {
          return PasswordChangeVM();
        },
        onViewModelReady: (model) {},
        builder: (context, model, child) {
          return StatusbarWidget(
            child: Scaffold(
              body: ListView(
                padding: EdgeInsets.zero,
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).padding.top + margin24,
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: margin16),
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
                          isChangePassword
                              ? Languages.of(context).changePassword
                              : Languages.of(context).createPassword,
                          style: mainBodyFont(context, type: FontBodyType.body1)
                              .copyWith(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(
                          height: margin32,
                        ),
                        isChangePassword
                            ? Container(
                                margin: EdgeInsets.only(bottom: margin24),
                                child: TitleWithWidget(
                                    title: Languages.of(context).oldPassword,
                                    validation: model.oldPasswordValidation,
                                    isRequired: true,
                                    child: CustomTextfield(
                                      hintText:
                                          Languages.of(context).oldPassword,
                                      obscureText: !model.showPassword,
                                      controller: model.oldPasswordController,
                                      onChanged: (value) {
                                        model.onOldPasswordValidation(
                                            context, isChangePassword, value);
                                      },
                                      suffixWidget: GestureDetector(
                                          onTap: () {
                                            model.onChangePassword(
                                                !model.showPassword);
                                          },
                                          child: Icon(
                                            model.showPassword
                                                ? Icons.visibility_off
                                                : Icons.visibility,
                                            color: model.showPassword
                                                ? Theme.of(context).primaryColor
                                                : Colors.grey,
                                          )),
                                    )),
                              )
                            : Container(),
                        TitleWithWidget(
                            title: Languages.of(context).newPassword,
                            validation: model.passwordValidation,
                            isRequired: true,
                            child: CustomTextfield(
                              hintText: Languages.of(context).newPassword,
                              obscureText: !model.showPassword,
                              controller: model.passwordController,
                              onChanged: (value) {
                                model.onPasswordValidation(context, value);
                              },
                              suffixWidget: GestureDetector(
                                  onTap: () {
                                    model.onChangePassword(!model.showPassword);
                                  },
                                  child: Icon(
                                    model.showPassword
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    color: model.showPassword
                                        ? Theme.of(context).primaryColor
                                        : Colors.grey,
                                  )),
                            )),
                        SizedBox(
                          height: margin24,
                        ),
                        TitleWithWidget(
                            title: Languages.of(context).newPasswordConfirm,
                            validation: model.confirmValidation,
                            isRequired: true,
                            child: CustomTextfield(
                              controller: model.confirmController,
                              obscureText: !model.showPassword,
                              onChanged: (value) {
                                model.onConfirmValidation(context, value);
                              },
                              hintText:
                                  Languages.of(context).newPasswordConfirm,
                              suffixWidget: GestureDetector(
                                  onTap: () {
                                    model.onChangePassword(!model.showPassword);
                                  },
                                  child: Icon(
                                    model.showPassword
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    color: model.showPassword
                                        ? Theme.of(context).primaryColor
                                        : Colors.grey,
                                  )),
                            )),
                        SizedBox(
                          height: margin48,
                        ),
                        CustomButton(
                          title: Languages.of(context).save,
                          onTap: () {
                            model.onSavePassword(context, isChangePassword);
                          },
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }
}
