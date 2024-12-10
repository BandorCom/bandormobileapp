import 'dart:io';

import 'package:bandar_motor/app/login/login_service.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_state.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/profile_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/photo_source_picker_widget.dart';
import 'package:bandar_motor/shared/widgets/search_bottomsheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';
import 'package:string_validator/string_validator.dart';
import 'package:image_picker/image_picker.dart';

class ProfileEditVM extends BaseViewModel {
  File? selectedAvatar;
  String currentAvatar = '';
  FetchCubit provinceCubit = FetchCubit();
  FetchCubit cityCubit = FetchCubit();
  FetchCubit districtCubit = FetchCubit();
  FetchCubit villageCubit = FetchCubit();

  TextEditingController nameController = TextEditingController();
  String email = '';
  TextEditingController phoneController = TextEditingController();
  TextEditingController bioController = TextEditingController();
  bool privacyPhone = false;
  bool gender = true;
  DateTime? selectedBirthDate;

  String? idProvince;
  String? idCity;
  String? idDistrict;
  String? idVillage;
  TextEditingController addressController = TextEditingController();

  String? nameValidation;
  String? phoneValidation;
  String? provinceValidation;
  String? cityValidation;
  String? districtValidation;
  String? subDistrictValidation;

  onPickBirthDate(BuildContext context) async {
    DateTime? result = await showDatePicker(
        context: context,
        initialDate: selectedBirthDate ??
            DateTime.now().subtract(const Duration(days: 365 * 17)),
        firstDate: DateTime.now().subtract(const Duration(days: 365 * 80)),
        lastDate: DateTime.now().subtract(const Duration(days: 365 * 10)));

    if (result != null) {
      selectedBirthDate = result;
      notifyListeners();
    }
  }

  onChangeGender(bool value) {
    gender = value;
    notifyListeners();
  }

  onChangePrivasi(bool value) {
    privacyPhone = value;
    notifyListeners();
  }

  onPickPhoto(BuildContext context) async {
    bool? resultPick = await showModalBottomSheet(
        context: context,
        backgroundColor: isDarkTheme(context) ? Colors.black : Colors.white,
        constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height * 0.4,
            maxHeight: MediaQuery.of(context).size.height * 0.4),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20), topRight: Radius.circular(20)),
        ),
        builder: (context) {
          return const PhotoPickerSource();
        });
    if (resultPick != null) {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
          source: resultPick ? ImageSource.camera : ImageSource.gallery);
      if (image != null) {
        selectedAvatar = File(image.path);
        notifyListeners();
      }
    }
  }

  onInitData(BuildContext context) {
    provinceCubit.onLoadProvince(context);
    AuthState state = BlocProvider.of<ProfileCubit>(context).state;
    if (state is ProfileLoaded) {
      nameController.text = state.data.name;
      email = state.data.email;
      currentAvatar = state.data.avatar;
      phoneController.text = state.data.phone ?? '';
      bioController.text = state.data.bio ?? '';
      addressController.text = state.data.address ?? '';
      gender = state.data.gender == null ? true : state.data.gender == 'male';
      selectedBirthDate = state.data.dateOfBirth == null
          ? null
          : DateFormat('yyyy-MM-dd')
              .parse(state.data.dateOfBirth!.substring(0, 10));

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

  onVillageValidation(BuildContext context) {
    if (idVillage == null) {
      provinceValidation = Languages.of(context)
          .requiredField(Languages.of(context).subdistrict);
    } else {
      provinceValidation = null;
    }
    notifyListeners();
  }

  onDistrictValidation(BuildContext context) {
    if (idDistrict == null) {
      districtValidation =
          Languages.of(context).requiredField(Languages.of(context).district);
    } else {
      districtValidation = null;
    }
    notifyListeners();
  }

  onCityValidation(BuildContext context) {
    if (idCity == null) {
      cityValidation =
          Languages.of(context).requiredField(Languages.of(context).city);
    } else {
      cityValidation = null;
    }
    notifyListeners();
  }

  onProvinceValidation(BuildContext context) {
    if (idProvince == null) {
      provinceValidation =
          Languages.of(context).requiredField(Languages.of(context).province);
    } else {
      provinceValidation = null;
    }
    notifyListeners();
  }

  onPhoneValidation(BuildContext context, String value) {
    if (value.isEmpty) {
      phoneValidation = Languages.of(context).pleseEnterPhoneNumber;
    } else {
      if (!(isNumeric(value) && value.length >= 6)) {
        phoneValidation = Languages.of(context).invliadPhoneNumber;
      } else {
        phoneValidation = null;
      }
    }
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

  onPickProvince(BuildContext context, Map<String, dynamic> data) async {
    int? result = await modalBottomSheetWithSearch(
      context,
      data: List.generate(data.keys.toList().length, (index) {
        return data[data.keys.toList()[index]];
      }),
      title: Languages.of(context).province,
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
      title: Languages.of(context).city,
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
      title: Languages.of(context).district,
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
      title: Languages.of(context).subdistrict,
    );

    if (result != null) {
      idVillage = data.keys.toList()[result];
      notifyListeners();
    }
  }

  onSaveProfile(BuildContext context) {
    onNameValidation(context, nameController.text);
    onPhoneValidation(context, phoneController.text);
    onProvinceValidation(context);
    onCityValidation(context);
    onDistrictValidation(context);
    onVillageValidation(context);

    if (nameValidation == null &&
        phoneValidation == null &&
        provinceValidation == null &&
        cityValidation == null &&
        districtValidation == null &&
        subDistrictValidation == null) {
      LoginService.updateProfile(context,
              name: nameController.text,
              email: email,
              phone: phoneController.text,
              isPrivate: privacyPhone,
              gender: gender ? 'male' : 'female',
              provinceId: idProvince!,
              cityId: idCity!,
              districtId: idDistrict!,
              villageId: idVillage!)
          .then((value) {
        if (value.status == RequestStatus.successRequest) {
          BlocProvider.of<ProfileCubit>(context).onLoadProfile(context);
          Navigator.pop(context);
          showSnackbar(context,
              title: Languages.of(context).updateProfile,
              message: Languages.of(context).successSaveProfile,
              customColor: Colors.green);
        } else {
          showSnackbar(context,
              title: Languages.of(context).updateProfile,
              message: Languages.of(context).failedSaveProfile,
              customColor: Colors.orange);
        }
      });
    } else {
      showSnackbar(context,
          title: Languages.of(context).updateProfile,
          message: Languages.of(context).checkYourSubmission,
          customColor: Colors.orange);
    }
  }
}
