import 'package:bandar_motor/app/login/login_service.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:stacked/stacked.dart';

class PasswordChangeVM extends BaseViewModel {
  TextEditingController oldPasswordController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmController = TextEditingController();

  String? oldPasswordValidation;
  String? passwordValidation;
  String? confirmValidation;

  bool showPassword = false;

  onChangePassword(bool value) {
    showPassword = value;
    notifyListeners();
  }

  onOldPasswordValidation(BuildContext context, bool isRequired, String value) {
    if (isRequired) {
      oldPasswordValidation = null;
    } else {
      if (value.isEmpty) {
        oldPasswordValidation = Languages.of(context).pleaseEnterPassword;
      } else {
        if (value.length < 6) {
          oldPasswordValidation = Languages.of(context).invalidPassword;
        } else {
          oldPasswordValidation = null;
        }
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

  onSavePassword(BuildContext context, bool isChangePassword) {
    if (isChangePassword) {
      onOldPasswordValidation(context, true, oldPasswordController.text);
    }
    onPasswordValidation(context, passwordController.text);
    onConfirmValidation(context, confirmController.text);

    if (oldPasswordValidation == null &&
        passwordValidation == null &&
        confirmValidation == null) {
      EasyLoading.show();
      LoginService.changePassword(context,
              newPassword: passwordController.text,
              password: isChangePassword ? oldPasswordController.text : null)
          .then((value) {
        EasyLoading.dismiss();
        if (value.status == RequestStatus.successRequest) {
          Navigator.pop(context);
          showSnackbar(context,
              title: isChangePassword
                  ? Languages.of(context).changePassword
                  : Languages.of(context).createPassword,
              message: 'Berhasil menyimpan password',
              customColor: Colors.green);
        } else {
          showSnackbar(context,
              title: isChangePassword
                  ? Languages.of(context).changePassword
                  : Languages.of(context).createPassword,
              message: 'Gagal menyimpan password, silahkan coba lagi',
              customColor: Colors.orange);
        }
      });
    } else {
      showSnackbar(context,
          title: isChangePassword
              ? Languages.of(context).changePassword
              : Languages.of(context).createPassword,
          message: Languages.of(context).checkYourSubmission,
          customColor: Colors.orange);
    }
  }
}
