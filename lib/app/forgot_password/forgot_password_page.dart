import 'package:bandar_motor/app/forgot_password/forgot_password_vm.dart';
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

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ForgotPasswordVM>.reactive(
        viewModelBuilder: () {
          return ForgotPasswordVM();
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
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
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
                  ),
                  SizedBox(
                    height: margin24 / 2,
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: margin16),
                    child: Text(
                      Languages.of(context).forgotPassword,
                      style: mainBodyFont(context, type: FontBodyType.body2)
                          .copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: margin16),
                    child: Text(Languages.of(context).forgotPasswordDesc,
                        style: mainBodyFont(context,
                            type: FontBodyType.body4, textOpacity: 0.54)),
                  ),
                  SizedBox(
                    height: margin40,
                  ),
                  Container(
                      margin: EdgeInsets.symmetric(horizontal: margin16),
                      child: Column(children: [
                        TitleWithWidget(
                            title: 'Email',
                            validation: model.emailValidation,
                            child: CustomTextfield(
                              hintText: 'Email',
                              controller: model.emailController,
                              onChanged: (value) {
                                model.onEmailValidation(context, value);
                              },
                            )),
                        SizedBox(
                          height: margin32,
                        ),
                        CustomButton(
                          title: Languages.of(context).login,
                          onTap: () {
                            model.onSubmit(context);
                          },
                        ),
                      ])),
                  SizedBox(
                    height: margin32,
                  )
                ],
              )));
        });
  }
}
