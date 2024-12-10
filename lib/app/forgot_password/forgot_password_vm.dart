import 'package:bandar_motor/app/login/login_service.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:stacked/stacked.dart';
import 'package:string_validator/string_validator.dart';

class ForgotPasswordVM extends BaseViewModel {
  TextEditingController emailController = TextEditingController();
  String? emailValidation;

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

  onSubmit(BuildContext context) {
    onEmailValidation(context, emailController.text);

    if (emailValidation == null) {
      EasyLoading.show();
      LoginService.forgotPassword(context, email: emailController.text)
          .then((value) {
        EasyLoading.dismiss();
        if (value.status == RequestStatus.successRequest) {
          showSnackbar(context,
              title: Languages.of(context).forgotPassword,
              message: Languages.of(context).forgotPasswordSuccess,
              customColor: Colors.green);
          Navigator.pop(context);
        } else {
          showSnackbar(context,
              title: Languages.of(context).forgotPassword,
              message: Languages.of(context).forgotPasswordFailed,
              customColor: Colors.orange);
        }
      });
    } else {
      showSnackbar(context,
          title: Languages.of(context).forgotPassword,
          message: Languages.of(context).checkYourSubmission,
          customColor: Colors.orange);
    }
  }
}
