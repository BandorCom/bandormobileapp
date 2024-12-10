import 'package:bandar_motor/app/login/login_service.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileCubit extends Cubit<AuthState> {
  ProfileCubit() : super(AuthInitial());

  onRemoveProfile() {
    emit(AuthInitial());
  }

  onLoadProfile(BuildContext context) {
    emit(AuthLoading());
    LoginService.fetchProfile(context).then((value) {
      if (value.status == RequestStatus.successRequest) {
        emit(ProfileLoaded(value.data));
      } else {
        emit(AuthFailed());
      }
    });
  }
}
