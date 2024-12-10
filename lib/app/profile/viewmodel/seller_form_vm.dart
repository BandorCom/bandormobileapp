import 'package:bandar_motor/app/login/login_service.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_state.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/profile_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/widgets/search_bottomsheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';
import 'package:string_validator/string_validator.dart';

class SellerFormVM extends BaseViewModel {
  FetchCubit provinceCubit = FetchCubit();
  FetchCubit cityCubit = FetchCubit();
  FetchCubit districtCubit = FetchCubit();
  FetchCubit villageCubit = FetchCubit();

  TextEditingController phoneController = TextEditingController();
  TextEditingController bioController = TextEditingController();
  bool privacyPhone = false;
  bool isAgree = false;

  String? idProvince;
  String? idCity;
  String? idDistrict;
  String? idVillage;
  TextEditingController addressController = TextEditingController();

  String? phoneValidation;
  String? provinceValidation;
  String? cityValidation;
  String? districtValidation;
  String? subDistrictValidation;
  String? agreeValidation;
  String? addressValidation;

  onAggreeValidation() {
    if (isAgree) {
      agreeValidation = null;
    } else {
      agreeValidation = 'Mohon menyetujui ketentuan layanan yang berlaku';
    }
    notifyListeners();
  }

  onChangeAgree(bool value) {
    isAgree = value;
    if (value) {
      agreeValidation = null;
    }
    notifyListeners();
  }

  onChangePrivasi(bool value) {
    privacyPhone = value;
    notifyListeners();
  }

  onInitData(BuildContext context) {
    provinceCubit.onLoadProvince(context);
    AuthState state = BlocProvider.of<ProfileCubit>(context).state;
    if (state is ProfileLoaded) {
      phoneController.text = state.data.phone ?? '';
      bioController.text = state.data.bio ?? '';
      addressController.text = state.data.address ?? '';

      idProvince = state.data.provinceCode;
      if (idProvince != null) {
        cityCubit.onLoadCity(context, idProvince!);
      }
      idCity = state.data.cityCode;
      if (idCity != null) {
        districtCubit.onLoadDistrict(context, idCity!);
      }
      idDistrict = state.data.districtCode;
      if (idDistrict != null) {
        villageCubit.onLoadVillage(context, idDistrict!);
      }
      idVillage = state.data.villageCode;

      notifyListeners();
    }
  }

  onAddressValidation(String value) {
    if (value.isEmpty) {
      addressValidation = 'Mohon mengisi alamat Anda';
    } else {
      if (value.length < 10) {
        addressValidation = 'Minimal 10 karakter';
      } else {
        addressValidation = null;
      }
    }
    notifyListeners();
  }

  onVillageValidation() {
    if (idVillage == null) {
      provinceValidation = 'Mohon memilih kelurahan domisili Anda';
    } else {
      provinceValidation = null;
    }
    notifyListeners();
  }

  onDistrictValidation() {
    if (idDistrict == null) {
      districtValidation = 'Mohon memilih kecamatan domisili Anda';
    } else {
      districtValidation = null;
    }
    notifyListeners();
  }

  onCityValidation() {
    if (idCity == null) {
      cityValidation = 'Mohon memilih kota domisili Anda';
    } else {
      cityValidation = null;
    }
    notifyListeners();
  }

  onProvinceValidation() {
    if (idProvince == null) {
      provinceValidation = 'Mohon memilih provinsi domisili Anda';
    } else {
      provinceValidation = null;
    }
    notifyListeners();
  }

  onPhoneValidation(String value) {
    if (value.isEmpty) {
      phoneValidation = 'Mohon mengisi nomor HP Anda';
    } else {
      if (!(isNumeric(value) && value.length >= 6)) {
        phoneValidation = 'Mohon mengisi nomor HP dengan angka minimal 6 angka';
      } else {
        phoneValidation = null;
      }
    }
    notifyListeners();
  }

  onPickProvince(BuildContext context, Map<String, dynamic> data) async {
    int? result = await modalBottomSheetWithSearch(
      context,
      data: List.generate(data.keys.toList().length, (index) {
        return data[data.keys.toList()[index]];
      }),
      title: 'Provinsi',
    );

    if (result != null) {
      idProvince = data.keys.toList()[result];
      idCity = null;
      idDistrict = null;
      idVillage == null;
      if (context.mounted) {
        cityCubit.onLoadCity(context, idProvince!);
      }
      notifyListeners();
    }
  }

  onPickCity(BuildContext context, Map<String, dynamic> data) async {
    int? result = await modalBottomSheetWithSearch(
      context,
      data: List.generate(data.keys.toList().length, (index) {
        return data[data.keys.toList()[index]];
      }),
      title: 'Kota',
    );

    if (result != null) {
      idCity = data.keys.toList()[result];
      idDistrict = null;
      idVillage == null;
      if (context.mounted) {
        districtCubit.onLoadDistrict(context, idCity!);
      }
      notifyListeners();
    }
  }

  onPickDistrict(BuildContext context, Map<String, dynamic> data) async {
    int? result = await modalBottomSheetWithSearch(
      context,
      data: List.generate(data.keys.toList().length, (index) {
        return data[data.keys.toList()[index]];
      }),
      title: 'Kecamatan',
    );

    if (result != null) {
      idDistrict = data.keys.toList()[result];
      idVillage == null;
      if (context.mounted) {
        villageCubit.onLoadVillage(context, idDistrict!);
      }
      notifyListeners();
    }
  }

  onPickVillage(BuildContext context, Map<String, dynamic> data) async {
    int? result = await modalBottomSheetWithSearch(
      context,
      data: List.generate(data.keys.toList().length, (index) {
        return data[data.keys.toList()[index]];
      }),
      title: 'Kelurahan',
    );

    if (result != null) {
      idVillage = data.keys.toList()[result];
      notifyListeners();
    }
  }

  onSaveProfile(BuildContext context) {
    onPhoneValidation(phoneController.text);
    onAddressValidation(addressController.text);
    onProvinceValidation();
    onCityValidation();
    onDistrictValidation();
    onVillageValidation();
    onAggreeValidation();

    if (addressValidation == null &&
        agreeValidation == null &&
        phoneValidation == null &&
        provinceValidation == null &&
        cityValidation == null &&
        districtValidation == null &&
        subDistrictValidation == null) {
      LoginService.registerAsSeller(context,
              phone: phoneController.text,
              private: privacyPhone ? 'yes' : 'no',
              address: addressController.text,
              bio: bioController.text.isEmpty ? '-' : bioController.text,
              provinceCode: idProvince!,
              cityCode: idCity!,
              districtCode: idDistrict!,
              villageCode: idVillage!)
          .then((value) {
        if (value.status == RequestStatus.successRequest) {
          BlocProvider.of<ProfileCubit>(context).onLoadProfile(context);
          Navigator.pop(context);
          showSnackbar(context,
              title: 'Menjadi Seller',
              message: 'Berhasil menyimpan data seller',
              customColor: Colors.green);
        } else {
          showSnackbar(context,
              title: 'Menjadi Seller',
              message: 'Gagal menyimpan data, silahkan coba lagi',
              customColor: Colors.orange);
        }
      });
    } else {
      showSnackbar(context,
          title: 'Simpan Profile',
          message: 'Mohon cek kembali isian Anda',
          customColor: Colors.orange);
    }
  }
}
