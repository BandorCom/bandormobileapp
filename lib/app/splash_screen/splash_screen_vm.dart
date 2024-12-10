import 'package:bandar_motor/app/home/pages/home_page.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class SplashScreenVM extends BaseViewModel {
  onInit(BuildContext context) {
    BlocProvider.of<AuthCubit>(context).loadSession(context);
    Future.delayed(const Duration(seconds: 3), () async {
      Navigator.push(
          context, MaterialPageRoute(builder: (_) => const HomePage()));
    });
  }
}
