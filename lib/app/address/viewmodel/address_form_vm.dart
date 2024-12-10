import 'dart:convert';
import 'dart:developer';

import 'package:bandar_motor/app/address/address_pin_page.dart';
import 'package:bandar_motor/app/profile/services/address_service.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/address_cubit.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/models/address_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:stacked/stacked.dart';
import 'package:string_validator/string_validator.dart';

class AddressFormVM extends BaseViewModel {
  TextEditingController addressNameController = TextEditingController();
  bool isHome = true;
  TextEditingController contactNameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController noteController = TextEditingController();
  TextEditingController postalCodeController = TextEditingController();

  TextEditingController provinceController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController districtController = TextEditingController();
  TextEditingController subdistrictController = TextEditingController();

  LatLng? selectedCoordinate;
  // LatLng selectedCoordinate = LatLng(-6.971725242621833, 107.58297643782731);
  MapController? mapController;

  String? addressNameValidation;
  String? contactNameValidation;
  String? phoneValidation;
  String? addressValidation;
  String? postalCodeValidation;
  String? pinPointValidation;
  String? provinceValidation;
  String? cityValidation;
  String? districtValidation;
  String? subdistrictValidation;
  // String? noteValidation;

  // onChangeNote(String value) {
  //   if (value.isEmpty) {
  //     noteValidation = 'Mohon mengisi catatan alamat';
  //   } else {
  //     noteValidation = null;
  //   }
  //   notifyListeners();
  // }

  onProvinceValidation(String value) {
    if (value.isEmpty) {
      provinceValidation = 'Mohon mengisi provinsi alamat';
    } else {
      provinceValidation = null;
    }
    notifyListeners();
  }

  onCityValidation(String value) {
    if (value.isEmpty) {
      cityValidation = 'Mohon mengisi kota alamat';
    } else {
      cityValidation = null;
    }
    notifyListeners();
  }

  onDistrictValidation(String value) {
    if (value.isEmpty) {
      districtValidation = 'Mohon mengisi kecamatan alamat';
    } else {
      districtValidation = null;
    }
    notifyListeners();
  }

  onSubdistrictValidation(String value) {
    if (value.isEmpty) {
      subdistrictValidation = 'Mohon mengisi kelurahan alamat';
    } else {
      subdistrictValidation = null;
    }
    notifyListeners();
  }

  onPinPointValidation() {
    if (selectedCoordinate == null) {
      pinPointValidation = 'Mohon memilih koordinat alamat';
    } else {
      pinPointValidation = null;
    }
    notifyListeners();
  }

  onChangeAddressName(String value) {
    if (value.isEmpty) {
      addressNameValidation = 'Mohon untuk mengisi nama Alamat';
    } else {
      addressNameValidation = null;
    }
    notifyListeners();
  }

  onChangeName(String value) {
    if (value.isEmpty) {
      contactNameValidation =
          'Mohon mengisi kontak yang dapat dihubungi untuk alamat ini';
    } else {
      contactNameValidation = null;
    }
    notifyListeners();
  }

  onChangePhone(String value) {
    if (value.isNotEmpty) {
      if (isNumeric(value) && value.length > 6) {
        phoneValidation = null;
      } else {
        phoneValidation = 'Nomor Handphone tidak valid';
      }
    } else {
      phoneValidation =
          'Mohon mengisi kontak yang dapat dihubungi untuk alamat ini';
    }
    notifyListeners();
  }

  onChangeAddress(String value) {
    if (value.isEmpty) {
      addressValidation = 'Mohon untuk mengisi Alamat';
    } else {
      addressValidation = null;
    }
    notifyListeners();
  }

  onChangePostal(String value) {
    if (value.length != 5) {
      postalCodeValidation = 'Mohon untuk mengisi kode pos';
    } else {
      postalCodeValidation = null;
    }
    notifyListeners();
  }

  onChangeHomeStatus(bool value) {
    isHome = value;
    notifyListeners();
  }

  onInitData(AddressModel? data) {
    Future.delayed(const Duration(seconds: 0), () {
      mapController = MapController();
      notifyListeners();
    });

    if (data != null) {
      addressNameController.text = data.name;
      isHome = data.label == 'Rumah';

      try {
        Map<String, dynamic> dataRawAddress = json.decode(data.address);

        addressController.text = dataRawAddress['address'];
        provinceController.text = dataRawAddress['province'];
        cityController.text = dataRawAddress['city'];
        districtController.text = dataRawAddress['district'];
        subdistrictController.text = dataRawAddress['subDistrict'];
      } catch (e) {
        try {
          List<dynamic> dataRawAddress = json.decode(data.address);
          addressController.text = dataRawAddress[0];
          provinceController.text = dataRawAddress[1];
          cityController.text = dataRawAddress[2];
          districtController.text = dataRawAddress[3];
          subdistrictController.text = dataRawAddress[4];
        } catch (e) {
          addressController.text = data.address;
        }
      }

      postalCodeController.text = data.postalCode;
      noteController.text = data.note;
      selectedCoordinate =
          LatLng(double.parse(data.latitude), double.parse(data.longitude));
      contactNameController.text = data.contactName;
      phoneController.text = data.contactPhone;
      notifyListeners();
    }
  }

  onTapPinPoint(BuildContext context) async {
    PermissionStatus locationStatus = await Permission.location.status;

    if (locationStatus.isGranted) {
      if (context.mounted) {
        LatLng? result = await Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => AddressPinPage(
                      currentLocation: selectedCoordinate,
                    )));

        if (result != null) {
          selectedCoordinate = result;
          pinPointValidation = null;
          Future.delayed(const Duration(seconds: 0), () {
            mapController?.move(selectedCoordinate!, 17);
          });

          AddressService.getDetailAddress(
            context,
            latitude: result.latitude.toString(),
            longitude: result.longitude.toString(),
          ).then((value) {
            if (value.status == RequestStatus.successRequest) {
              AddressOsmModel dataAddress = value.data;
              addressController.text = dataAddress.displayName;
              cityController.text = dataAddress.city;
              subdistrictController.text = dataAddress.village;
              districtController.text = dataAddress.state;
              postalCodeController.text = dataAddress.postalCode;
            }
          });

          notifyListeners();
        }
      }
    } else {
      Permission.location.request();
    }
  }

  onSubmit(BuildContext context, {bool isOrigin = true, AddressModel? data}) {
    onChangeAddressName(addressNameController.text);
    onChangeAddress(addressController.text);
    onChangePostal(postalCodeController.text);
    onPinPointValidation();
    onChangeName(contactNameController.text);
    onChangePhone(phoneController.text);
    onProvinceValidation(provinceController.text);
    onCityValidation(cityController.text);
    onDistrictValidation(districtController.text);
    onSubdistrictValidation(subdistrictController.text);
    // onChangeNote(noteController.text);

    if (addressNameValidation == null &&
        addressValidation == null &&
        provinceValidation == null &&
        cityValidation == null &&
        districtValidation == null &&
        subdistrictValidation == null &&
        // noteValidation == null &&
        postalCodeValidation == null &&
        pinPointValidation == null &&
        contactNameValidation == null &&
        phoneValidation == null) {
      String addressFinal = json.encode([
        addressController.text,
        provinceController.text,
        cityController.text,
        districtController.text
      ]);

      EasyLoading.show();
      AddressService.saveAddress(
        context,
        id: data?.id,
        address: addressFinal,
        contactName: contactNameController.text,
        contactPhone: phoneController.text,
        label: isHome ? 'Rumah' : 'Kantor',
        name: addressNameController.text,
        postalCode: postalCodeController.text,
        selectedCoordinate: selectedCoordinate!,
        note: noteController.text,
        type: isOrigin ? 'origin' : 'destination',
      ).then((value) {
        EasyLoading.dismiss();
        if (value.status == RequestStatus.successRequest) {
          BlocProvider.of<AddressCubit>(context).onLoadDataAddress(context);
          Navigator.pop(
            context,
          );
          showSnackbar(context,
              title: 'Alamat',
              message: 'Berhasil menyimpan data alamat',
              customColor: Colors.green);
        } else {
          showSnackbar(context,
              title: 'Alamat',
              message: value.data ?? 'Gagal menyimpan data, silahkan coba lagi',
              customColor: Colors.orange);
        }
      });
    } else {
      showSnackbar(context,
          title: 'Alamat',
          message: 'Mohon cek kembali isian Anda',
          customColor: Colors.orange);
    }
  }
}
