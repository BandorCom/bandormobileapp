import 'dart:developer';

import 'package:bandar_motor/app/register/register_page.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_cubit.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:stacked/stacked.dart';
import 'package:string_validator/string_validator.dart';

class LoginVM extends BaseViewModel {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool showPassword = false;
  String? emailValidation;
  String? passwordValidation;

  onChangePassword(bool value) {
    showPassword = value;
    notifyListeners();
  }

  onEmailValidation(BuildContext context, String value) {
    if (value.isEmpty) {
      emailValidation = Languages.of(context).pleaseEnterEmail;
    } else {
      if (isEmail(value)) {
        emailValidation = null;
      } else {
        emailValidation = Languages.of(context).invalidEmail;
      }
    }
    notifyListeners();
  }

  onPasswordValidation(BuildContext context, String value) {
    if (value.isEmpty) {
      passwordValidation = Languages.of(context).pleaseEnterPassword;
    } else {
      if (value.length < 6) {
        passwordValidation = Languages.of(context).invalidPassword;
      } else {
        passwordValidation = null;
      }
    }
    notifyListeners();
  }

  onTapRegister(BuildContext context) {
    Navigator.push(
        context, MaterialPageRoute(builder: (_) => const RegisterPage()));
  }

  onTapLogin(BuildContext context) {
    onEmailValidation(context, emailController.text);
    onPasswordValidation(context, passwordController.text);

    if (emailValidation == null && passwordValidation == null) {
      BlocProvider.of<AuthCubit>(context).onLogin(context,
          email: emailController.text,
          password: passwordController.text, onSuccess: () {
        Navigator.pop(context);
        showSnackbar(context,
            title: Languages.of(context).login,
            message: Languages.of(context).loginSuccesed,
            customColor: Colors.green);
      });
    } else {
      showSnackbar(context,
          title: Languages.of(context).login,
          message: Languages.of(context).checkYourSubmission,
          customColor: Colors.orange);
    }
  }

  onLoginFacebook(BuildContext context) async {
    try {
      final LoginResult loginResult =
          await FacebookAuth.instance.login(permissions: []);

      if (loginResult.status == LoginStatus.success) {
        if (context.mounted) {
          final AccessToken accessToken = loginResult.accessToken!;

          // log(accessToken.tokenString);
          BlocProvider.of<AuthCubit>(context)
              // ignore: use_build_context_synchronously
              .onLoginWithFacebook(context,
                  accessToken: accessToken.tokenString, onSuccess: () {
            Navigator.pop(context);
            showSnackbar(context,
                title: Languages.of(context).login,
                message: Languages.of(context).loginSuccesed,
                customColor: Colors.green);
          });
        }
      } else {
        if (context.mounted) {
          showSnackbar(context,
              title: 'Login dengan Facebook',
              message: 'Gagal login dengan facebook, silahkan coba lagi nanti',
              customColor: Colors.orange);
        }
      }
    } catch (e) {
      if (context.mounted) {
        showSnackbar(context,
            title: 'Login dengan Facebook',
            message: 'Gagal login dengan facebook, silahkan coba lagi nanti',
            customColor: Colors.orange);
      }
    }
  }

  onLoginGoogle(BuildContext context) async {
    try {
      GoogleSignInAccount? resultGoogle = await GoogleSignIn(
              clientId:
                  '749900378762-7nekv828hiqoqnneevg2vd5qo94jh9mt.apps.googleusercontent.com')
          .signIn();

      if (resultGoogle != null && context.mounted) {
        String? accessToken = (await resultGoogle.authentication).accessToken;
        // ignore: use_build_context_synchronously
        BlocProvider.of<AuthCubit>(context).onLoginWithGoogle(context,
            accessToken: accessToken!, onSuccess: () {
          Navigator.pop(context);
          showSnackbar(context,
              title: Languages.of(context).login,
              message: Languages.of(context).loginSuccesed,
              customColor: Colors.green);
        });
      }
    } catch (e) {
      log(e.toString());
      showSnackbar(context,
          title: 'Masuk',
          message: 'Gagal masuk menggunakan google',
          customColor: Colors.orange);
    }
  }
}
