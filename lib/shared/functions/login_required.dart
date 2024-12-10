import 'package:bandar_motor/app/login/login_page.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_cubit.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

loginRequired(BuildContext context, {Function? onLoggedIn}) {
  AuthState state = BlocProvider.of<AuthCubit>(context).state;
  if (state is AuthLoaded) {
    if (onLoggedIn != null) {
      onLoggedIn();
    }
  } else {
    Navigator.push(
        context, MaterialPageRoute(builder: (_) => const LoginPage()));
  }
}
