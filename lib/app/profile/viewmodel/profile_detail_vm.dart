import 'package:bandar_motor/shared/cubits/auth_cubit/auth_state.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/profile_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class ProfileDetailVM extends BaseViewModel {
  FetchCubit provinceCubit = FetchCubit();
  FetchCubit cityCubit = FetchCubit();
  FetchCubit districtCubit = FetchCubit();
  FetchCubit villageCubit = FetchCubit();

  onInitData(BuildContext context) {
    provinceCubit.onLoadProvince(context);
    AuthState state = BlocProvider.of<ProfileCubit>(context).state;
    if (state is ProfileLoaded) {
      if (state.data.provinceCode != null) {
        cityCubit.onLoadCity(context, state.data.provinceCode!);
      }

      if (state.data.cityCode != null) {
        districtCubit.onLoadDistrict(context, state.data.cityCode!);
      }

      if (state.data.districtCode != null) {
        villageCubit.onLoadVillage(context, state.data.districtCode!);
      }

      notifyListeners();
    }
  }
}
