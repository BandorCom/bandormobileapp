import 'package:bandar_motor/app/register/register_service.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:stacked/stacked.dart';
import 'package:string_validator/string_validator.dart';

class RegisterVM extends BaseViewModel {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmController = TextEditingController();

  String? nameValidation;
  String? emailValidation;
  String? passwordValidation;
  String? confirmValidation;

  bool showPassword = false;

  onChangePassword(bool value) {
    showPassword = value;
    notifyListeners();
  }

  onNameValidation(BuildContext context, String value) {
    if (value.isEmpty) {
      nameValidation = Languages.of(context).pleaseEnterName;
    } else {
      if (isAlpha(value.replaceAll(' ', ''))) {
        nameValidation = null;
      } else {
        nameValidation = Languages.of(context).invalidName;
      }
    }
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

  onConfirmValidation(BuildContext context, String value) {
    if (value.isEmpty) {
      confirmValidation = Languages.of(context).pleaseEnterConfirmPassword;
    } else {
      if (value == passwordController.text) {
        confirmValidation = null;
      } else {
        confirmValidation = Languages.of(context).invalidConfirm;
      }
    }
    notifyListeners();
  }

  onRegisterTap(BuildContext context) {
    onNameValidation(context, nameController.text);
    onEmailValidation(context, emailController.text);
    onPasswordValidation(context, passwordController.text);
    onConfirmValidation(context, confirmController.text);

    if (nameValidation == null &&
        emailValidation == null &&
        passwordValidation == null &&
        confirmValidation == null) {
      EasyLoading.show();
      RegisterService.register(context,
              email: emailController.text,
              name: nameController.text,
              password: passwordController.text)
          .then((value) {
        EasyLoading.dismiss();
        if (value.status == RequestStatus.successRequest) {
          Navigator.pop(context);
          showSnackbar(context,
              title: Languages.of(context).register,
              message: Languages.of(context).successRegister,
              customColor: Colors.green);
        } else {
          showSnackbar(context,
              title: Languages.of(context).register,
              message: Languages.of(context).failedRegister,
              customColor: Colors.orange);
        }
      });
    } else {
      showSnackbar(context,
          title: Languages.of(context).register,
          message: Languages.of(context).checkYourSubmission,
          customColor: Colors.orange);
    }
  }
}
