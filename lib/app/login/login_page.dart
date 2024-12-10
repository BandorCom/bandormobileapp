import 'package:bandar_motor/app/forgot_password/forgot_password_page.dart';
import 'package:bandar_motor/app/login/login_vm.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:bandar_motor/shared/widgets/custom_textfield.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:bandar_motor/shared/widgets/title_with_widget.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<LoginVM>.reactive(
        viewModelBuilder: () {
          return LoginVM();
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
                      Languages.of(context).login,
                      style: mainBodyFont(context, type: FontBodyType.body2)
                          .copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: margin16),
                    child: Text(Languages.of(context).loginDesc,
                        style: mainBodyFont(context,
                            type: FontBodyType.body4, textOpacity: 0.54)),
                  ),
                  SizedBox(
                    height: margin40,
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: margin16),
                    child: Column(
                      children: [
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
                          height: margin16,
                        ),
                        TitleWithWidget(
                            title: Languages.of(context).password,
                            validation: model.passwordValidation,
                            child: CustomTextfield(
                              hintText: Languages.of(context).password,
                              controller: model.passwordController,
                              onChanged: (value) {
                                model.onPasswordValidation(context, value);
                              },
                              obscureText: !model.showPassword,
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
                          height: margin8,
                        ),
                        Container(
                          alignment: Alignment.centerRight,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>
                                          const ForgotPasswordPage()));
                            },
                            child: Text(
                              "${Languages.of(context).forgotPassword}?",
                              style: mainBody4.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).primaryColor),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: margin32,
                        ),
                        CustomButton(
                          title: Languages.of(context).login,
                          onTap: () {
                            model.onTapLogin(context);
                          },
                        ),
                        SizedBox(
                          height: margin16,
                        ),
                        RichText(
                            text: TextSpan(children: [
                          TextSpan(
                              text: Languages.of(context).doesntHaveAccount,
                              style: mainBodyFont(context,
                                      type: FontBodyType.body5)
                                  .copyWith(
                                fontSize: 12,
                              )),
                          TextSpan(
                              text: Languages.of(context).registerHere,
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  model.onTapRegister(context);
                                },
                              style: mainBody5.copyWith(
                                  fontSize: 12,
                                  color: Theme.of(context).primaryColor,
                                  fontWeight: FontWeight.bold))
                        ])),
                        SizedBox(
                          height: margin24,
                        ),
                        Row(
                          children: [
                            Expanded(
                                child: Container(
                              width: double.infinity,
                              height: 1,
                              color: isDarkTheme(context)
                                  ? Colors.white24
                                  : Colors.black26,
                            )),
                            Container(
                              margin:
                                  EdgeInsets.symmetric(horizontal: margin16),
                              child: Text(
                                Languages.of(context).orLoginWith,
                                style: mainBodyFont(context,
                                    type: FontBodyType.body5),
                              ),
                            ),
                            Expanded(
                                child: Container(
                              width: double.infinity,
                              height: 1,
                              color: isDarkTheme(context)
                                  ? Colors.white24
                                  : Colors.black26,
                            )),
                          ],
                        ),
                        SizedBox(
                          height: margin24,
                        ),
                        Row(
                          children: [
                            Expanded(
                                child: GestureDetector(
                              onTap: () {
                                model.onLoginGoogle(context);
                              },
                              child: Container(
                                padding:
                                    EdgeInsets.symmetric(vertical: margin8),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                        color: Theme.of(context).primaryColor),
                                    color: Colors.transparent),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 24,
                                      height: 24,
                                      child:
                                          Image.asset('assets/google_logo.png'),
                                    ),
                                    SizedBox(
                                      width: margin8,
                                    ),
                                    Text(
                                      'Google',
                                      style: mainBody5.copyWith(
                                          color:
                                              Theme.of(context).primaryColor),
                                    )
                                  ],
                                ),
                              ),
                            )),
                            SizedBox(
                              width: margin16,
                            ),
                            Expanded(
                                child: GestureDetector(
                              onTap: () {
                                model.onLoginFacebook(context);
                              },
                              child: Container(
                                padding:
                                    EdgeInsets.symmetric(vertical: margin8),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                        color: Theme.of(context).primaryColor),
                                    color: Colors.transparent),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: Image.asset(
                                            'assets/facebook_logo.png')),
                                    SizedBox(
                                      width: margin8,
                                    ),
                                    Text(
                                      'Facebook',
                                      style: mainBody5.copyWith(
                                          color:
                                              Theme.of(context).primaryColor),
                                    )
                                  ],
                                ),
                              ),
                            ))
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: margin32,
                  )
                ],
              )));
        });
  }
}
