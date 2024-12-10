import 'dart:convert';

import 'package:bandar_motor/app/cart/cubits/cart_cubit.dart';
import 'package:bandar_motor/app/cart/cubits/cart_state.dart';
import 'package:bandar_motor/app/login/login_service.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_state.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/profile_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/address_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/bank_cubit.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  logoutSession(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    BlocProvider.of<CartCubit>(context).emit(CartInitial());
    prefs.remove('login');
    emit(AuthInitial());
  }

  createSession(UserModel data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('login', json.encode(data.toJson()));
  }

  loadSession(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString('login');
    if (data != null) {
      emit(AuthLoaded(UserModel.fromJson(json.decode(data))));
      if (context.mounted) {
        BlocProvider.of<ProfileCubit>(context).onLoadProfile(context);
        BlocProvider.of<BankCubit>(context).onLoadDataBank(context);
        BlocProvider.of<AddressCubit>(context).onLoadDataAddress(context);
      }
    }
  }

  onLoginWithGoogle(BuildContext context,
      {required String accessToken, required Function onSuccess}) {
    EasyLoading.show();
    LoginService.loginGoogle(context, accessToken: accessToken).then((value) {
      EasyLoading.dismiss();
      if (value.status == RequestStatus.successRequest) {
        UserModel data = value.data;
        createSession(data);
        emit(AuthLoaded(data));
        BlocProvider.of<ProfileCubit>(context).onLoadProfile(context);
        BlocProvider.of<BankCubit>(context).onLoadDataBank(context);
        BlocProvider.of<CartCubit>(context).onLoadCart(context);
        BlocProvider.of<AddressCubit>(context).onLoadDataAddress(context);

        onSuccess();
      } else {
        showSnackbar(context,
            title: 'Masuk',
            message: 'Gagal masuk, silahkan coba lagi',
            customColor: Colors.orange);
      }
    });
  }

  onLoginWithFacebook(BuildContext context,
      {required String accessToken, required Function onSuccess}) {
    EasyLoading.show();
    LoginService.loginFacebook(context, accessToken: accessToken).then((value) {
      EasyLoading.dismiss();
      if (value.status == RequestStatus.successRequest) {
        UserModel data = value.data;
        createSession(data);
        emit(AuthLoaded(data));
        BlocProvider.of<ProfileCubit>(context).onLoadProfile(context);
        BlocProvider.of<BankCubit>(context).onLoadDataBank(context);
        BlocProvider.of<CartCubit>(context).onLoadCart(context);
        BlocProvider.of<AddressCubit>(context).onLoadDataAddress(context);

        onSuccess();
      } else {
        showSnackbar(context,
            title: 'Masuk',
            message: 'Gagal masuk, silahkan coba lagi',
            customColor: Colors.orange);
      }
    });
  }

  onLogin(BuildContext context,
      {required String email,
      required String password,
      required Function onSuccess}) {
    EasyLoading.show();
    LoginService.login(context, email: email, password: password).then((value) {
      EasyLoading.dismiss();
      if (value.status == RequestStatus.successRequest) {
        UserModel data = value.data;
        createSession(data);
        emit(AuthLoaded(data));
        BlocProvider.of<ProfileCubit>(context).onLoadProfile(context);
        BlocProvider.of<BankCubit>(context).onLoadDataBank(context);
        BlocProvider.of<CartCubit>(context).onLoadCart(context);
        BlocProvider.of<AddressCubit>(context).onLoadDataAddress(context);

        onSuccess();
      } else {
        showSnackbar(context,
            title: 'Masuk',
            message: 'Gagal masuk, silahkan coba lagi',
            customColor: Colors.orange);
      }
    });
  }
}
