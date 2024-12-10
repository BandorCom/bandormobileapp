import 'package:bandar_motor/app/register/register_vm.dart';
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

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<RegisterVM>.reactive(
        viewModelBuilder: () {
          return RegisterVM();
        },
        onViewModelReady: (model) {},
        builder: (context, model, child) {
          return StatusbarWidget(
              customBrightness:
                  isDarkTheme(context) ? Brightness.light : Brightness.dark,
              child: Scaffold(
                body: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    SizedBox(
                      height: MediaQuery.of(context).padding.top + 40,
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
                            Languages.of(context).register,
                            style:
                                mainBodyFont(context, type: FontBodyType.body2)
                                    .copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(Languages.of(context).registerDesc,
                              style: mainBodyFont(context)),
                          SizedBox(
                            height: margin40,
                          ),
                          TitleWithWidget(
                              title: Languages.of(context).name,
                              validation: model.nameValidation,
                              isRequired: true,
                              child: CustomTextfield(
                                hintText: Languages.of(context).name,
                                controller: model.nameController,
                                onChanged: (value) {
                                  model.onNameValidation(context, value);
                                },
                              )),
                          SizedBox(
                            height: margin16,
                          ),
                          TitleWithWidget(
                              title: 'Email',
                              validation: model.emailValidation,
                              isRequired: true,
                              child: CustomTextfield(
                                hintText: 'Email',
                                controller: model.emailController,
                                onChanged: (value) {
                                  model.onEmailValidation(context, value);
                                },
                              )),
                          SizedBox(
                            height: margin16,
                          ),
                          TitleWithWidget(
                              title: Languages.of(context).password,
                              validation: model.passwordValidation,
                              isRequired: true,
                              child: CustomTextfield(
                                hintText: Languages.of(context).password,
                                controller: model.passwordController,
                                obscureText: !model.showPassword,
                                onChanged: (value) {
                                  model.onPasswordValidation(context, value);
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
                          SizedBox(
                            height: margin16,
                          ),
                          TitleWithWidget(
                              title: Languages.of(context).confirmPassword,
                              validation: model.confirmValidation,
                              isRequired: true,
                              child: CustomTextfield(
                                hintText: Languages.of(context).confirmPassword,
                                obscureText: !model.showPassword,
                                controller: model.confirmController,
                                onChanged: (value) {
                                  model.onConfirmValidation(context, value);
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
                          SizedBox(
                            height: margin40,
                          ),
                          CustomButton(
                            title: Languages.of(context).register,
                            onTap: () {
                              model.onRegisterTap(context);
                            },
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: margin40,
                    )
                  ],
                ),
              ));
        });
  }
}
