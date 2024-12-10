import 'package:bandar_motor/app/address/viewmodel/address_form_vm.dart';
import 'package:bandar_motor/shared/models/address_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:bandar_motor/shared/widgets/custom_textfield.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:bandar_motor/shared/widgets/title_with_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:stacked/stacked.dart';

class AddressFormPage extends StatelessWidget {
  final bool isOrigin;
  final AddressModel? data;
  const AddressFormPage({super.key, this.isOrigin = true, this.data});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<AddressFormVM>.reactive(viewModelBuilder: () {
      return AddressFormVM();
    }, onViewModelReady: (model) {
      model.onInitData(data);
    }, builder: (context, model, child) {
      return StatusbarWidget(
          child: Scaffold(
        body: ListView(
          padding: EdgeInsets.symmetric(horizontal: margin16),
          children: [
            SizedBox(
              height: margin24 + MediaQuery.of(context).padding.top,
            ),
            Container(
              alignment: Alignment.centerLeft,
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(
                  Icons.arrow_back,
                  color: isDarkTheme(context) ? Colors.white : Colors.black87,
                ),
              ),
            ),
            SizedBox(
              height: margin8,
            ),
            Text(
              'Alamat Saya',
              style: mainBodyFont(context, type: FontBodyType.body1)
                  .copyWith(fontWeight: FontWeight.bold),
            ),
            Text(
              'Silahkan mengisi form dibawah ini\nuntuk menyimpan data alamat',
              style: mainBodyFont(context,
                  type: FontBodyType.body5, textOpacity: 0.54),
            ),
            SizedBox(
              height: margin24,
            ),
            TitleWithWidget(
              title: 'Nama Alamat',
              validation: model.addressNameValidation,
              isRequired: true,
              child: CustomTextfield(
                hintText: 'Contoh : Rumah, Kantor',
                controller: model.addressNameController,
                onChanged: (value) {
                  model.onChangeAddressName(value);
                },
              ),
            ),
            SizedBox(
              height: margin24 / 2,
            ),
            TitleWithWidget(
              title: 'Label Alamat',
              child: Row(
                children: [
                  Expanded(
                      child: GestureDetector(
                    onTap: () {
                      model.onChangeHomeStatus(true);
                    },
                    child: Container(
                        padding: EdgeInsets.symmetric(vertical: margin24 / 2),
                        decoration: BoxDecoration(
                            color: model.isHome
                                ? Theme.of(context).primaryColor
                                : Colors.transparent,
                            border: Border.all(
                                color: model.isHome
                                    ? Theme.of(context).primaryColor
                                    : isDarkTheme(context)
                                        ? Colors.white38
                                        : Colors.black38),
                            borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(8),
                                bottomLeft: Radius.circular(8))),
                        alignment: Alignment.center,
                        child: Text(
                          'Rumah',
                          style: mainBodyFont(context).copyWith(
                              color: model.isHome
                                  ? Colors.white
                                  : isDarkTheme(context)
                                      ? Colors.white54
                                      : Colors.black54),
                        )),
                  )),
                  Expanded(
                      child: GestureDetector(
                    onTap: () {
                      model.onChangeHomeStatus(false);
                    },
                    child: Container(
                        padding: EdgeInsets.symmetric(vertical: margin24 / 2),
                        decoration: BoxDecoration(
                            color: !model.isHome
                                ? Theme.of(context).primaryColor
                                : Colors.transparent,
                            border: Border.all(
                                color: !model.isHome
                                    ? Theme.of(context).primaryColor
                                    : isDarkTheme(context)
                                        ? Colors.white38
                                        : Colors.black38),
                            borderRadius: const BorderRadius.only(
                                topRight: Radius.circular(8),
                                bottomRight: Radius.circular(8))),
                        alignment: Alignment.center,
                        child: Text(
                          'Kantor',
                          style: mainBodyFont(context).copyWith(
                              color: !model.isHome
                                  ? Colors.white
                                  : isDarkTheme(context)
                                      ? Colors.white54
                                      : Colors.black54),
                        )),
                  )),
                ],
              ),
            ),
            SizedBox(
              height: margin16,
            ),
            TitleWithWidget(
                title: 'Koordinat Alamat',
                validation: model.pinPointValidation,
                isRequired: true,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                        child: model.selectedCoordinate != null
                            ? AspectRatio(
                                aspectRatio: 2 / 1,
                                child: FlutterMap(
                                  mapController: model.mapController,
                                  options: MapOptions(
                                      initialCenter: model.selectedCoordinate!,
                                      initialZoom: 17),
                                  children: [
                                    TileLayer(
                                      urlTemplate:
                                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                      userAgentPackageName:
                                          'dev.fleaflet.flutter_map.example',
                                    ),
                                    MarkerLayer(markers: [
                                      Marker(
                                          point: model.selectedCoordinate!,
                                          child: Icon(
                                            Icons.location_on,
                                            size: 40,
                                            color:
                                                Theme.of(context).primaryColor,
                                          ))
                                    ])
                                  ],
                                ),
                              )
                            : Text(
                                'Lokasi belum dipilih',
                                style: mainBodyFont(context,
                                        type: FontBodyType.body5)
                                    .copyWith(fontStyle: FontStyle.italic),
                              )),
                    SizedBox(
                      width: margin16,
                    ),
                    GestureDetector(
                      onTap: () {
                        model.onTapPinPoint(context);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            vertical: margin8, horizontal: margin16),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Theme.of(context).primaryColor),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.location_on,
                              color: Colors.white,
                            ),
                            SizedBox(
                              width: margin8,
                            ),
                            Text(
                              'Pilih Lokasi',
                              style: mainBody5.copyWith(color: Colors.white),
                            )
                          ],
                        ),
                      ),
                    )
                  ],
                )),
            model.selectedCoordinate == null
                ? Container()
                : Column(
                    children: [
                      SizedBox(
                        height: margin24 / 2,
                      ),
                      TitleWithWidget(
                        title: 'Provinsi',
                        isRequired: true,
                        validation: model.provinceValidation,
                        child: CustomTextfield(
                          controller: model.provinceController,
                          hintText: 'Provinsi',
                          onChanged: (value) {
                            model.onProvinceValidation(value);
                          },
                        ),
                      ),
                      SizedBox(
                        height: margin24 / 2,
                      ),
                      TitleWithWidget(
                        title: 'Kota',
                        isRequired: true,
                        validation: model.cityValidation,
                        child: CustomTextfield(
                          controller: model.cityController,
                          hintText: 'Kota',
                          onChanged: (value) {
                            model.onCityValidation(value);
                          },
                        ),
                      ),
                      SizedBox(
                        height: margin24 / 2,
                      ),
                      TitleWithWidget(
                        title: 'Kecamatan',
                        isRequired: true,
                        validation: model.districtValidation,
                        child: CustomTextfield(
                          controller: model.districtController,
                          hintText: 'Kecamatan',
                          onChanged: (value) {
                            model.onDistrictValidation(value);
                          },
                        ),
                      ),
                      SizedBox(
                        height: margin24 / 2,
                      ),
                      TitleWithWidget(
                        title: 'Kelurahan',
                        isRequired: true,
                        validation: model.subdistrictValidation,
                        child: CustomTextfield(
                          controller: model.subdistrictController,
                          hintText: 'Kelurahan',
                          onChanged: (value) {
                            model.onSubdistrictValidation(value);
                          },
                        ),
                      ),
                      SizedBox(
                        height: margin24 / 2,
                      ),
                      TitleWithWidget(
                        title: 'Alamat',
                        isRequired: true,
                        validation: model.addressValidation,
                        child: CustomTextfield(
                          hintText: 'Jl John doe no 12',
                          controller: model.addressController,
                          maxLines: 3,
                          onChanged: (value) {
                            model.onChangeAddress(value);
                          },
                        ),
                      ),
                    ],
                  ),
            SizedBox(
              height: margin24 / 2,
            ),
            TitleWithWidget(
              title: 'Kode Pos',
              isRequired: true,
              validation: model.postalCodeValidation,
              child: CustomTextfield(
                controller: model.postalCodeController,
                keyboardType: TextInputType.number,
                hintText: 'Kode Pos',
                maxLength: 5,
                onChanged: (value) {
                  model.onChangePostal(value);
                },
              ),
            ),
            SizedBox(
              height: margin24 / 2,
            ),
            TitleWithWidget(
              title: 'Catatan',
              isRequired: false,
              child: CustomTextfield(
                hintText: 'Contoh : Rumah warna hijau',
                controller: model.noteController,
                maxLines: 3,
              ),
            ),
            SizedBox(
              height: margin24 / 2,
            ),
            TitleWithWidget(
              title: 'Nama',
              isRequired: true,
              validation: model.contactNameValidation,
              child: CustomTextfield(
                controller: model.contactNameController,
                onChanged: (value) {
                  model.onChangeName(value);
                },
                hintText: 'Nama Kontak yang dapat dihubungi',
              ),
            ),
            SizedBox(
              height: margin24 / 2,
            ),
            TitleWithWidget(
              title: 'Nomor Handphone',
              isRequired: true,
              validation: model.phoneValidation,
              child: CustomTextfield(
                controller: model.phoneController,
                onChanged: (value) {
                  model.onChangePhone(value);
                },
                keyboardType: TextInputType.phone,
                hintText: 'Nomor Handphone Kontak yang dapat dihubungi',
              ),
            ),
            SizedBox(
              height: margin32,
            ),
            CustomButton(
              onTap: () {
                model.onSubmit(context, isOrigin: isOrigin, data: data);
              },
              title: 'Simpan',
            ),
            SizedBox(
              height: margin64,
            ),
          ],
        ),
      ));
    });
  }
}
