import 'package:bandar_motor/app/profile/viewmodel/seller_form_vm.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:bandar_motor/shared/widgets/custom_dropdown.dart';
import 'package:bandar_motor/shared/widgets/custom_textfield.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:bandar_motor/shared/widgets/title_with_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class SellerFormPage extends StatelessWidget {
  const SellerFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<SellerFormVM>.reactive(viewModelBuilder: () {
      return SellerFormVM();
    }, onViewModelReady: (model) {
      model.onInitData(context);
    }, builder: (context, model, child) {
      return StatusbarWidget(
          child: Scaffold(
        body: ListView(
          children: [
            SizedBox(
              height: MediaQuery.of(context).padding.top + margin24,
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: margin16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(
                      Icons.arrow_back,
                      color:
                          isDarkTheme(context) ? Colors.white : Colors.black87,
                    ),
                  ),
                  SizedBox(
                    height: margin8,
                  ),
                  Text(
                    'Daftar Sebagai Penjual',
                    style: mainBodyFont(context, type: FontBodyType.body1)
                        .copyWith(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Silahkan mengisi seluruh form yang bertandakan bintang\nuntuk mendaftar menjadi penjual',
                    style: mainBodyFont(context,
                        type: FontBodyType.body5, textOpacity: 0.54),
                  ),
                  SizedBox(
                    height: margin32,
                  ),
                  TitleWithWidget(
                    title: 'Nomor Handphone',
                    isRequired: true,
                    validation: model.phoneValidation,
                    child: CustomTextfield(
                      hintText: '8123456789',
                      controller: model.phoneController,
                      onChanged: (value) {
                        model.onPhoneValidation(value);
                      },
                      prefixWidget: Center(
                        widthFactor: 1,
                        child: Text(
                          '+62',
                          style: mainBody4.copyWith(color: Colors.black54),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: margin24,
                  ),
                  Row(
                    children: [
                      Expanded(
                          child: TitleWithWidget(
                              title: 'Privasi No HP',
                              child: RichText(
                                text: TextSpan(children: [
                                  TextSpan(
                                      text: 'Nomor Handphone Anda ',
                                      style: mainBodyFont(context,
                                          type: FontBodyType.body5,
                                          textOpacity: 0.54)),
                                  TextSpan(
                                      text: model.privacyPhone
                                          ? 'Disembunyikan '
                                          : 'Ditampilkan ',
                                      style: mainBodyFont(
                                        context,
                                        type: FontBodyType.body5,
                                      ).copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: model.privacyPhone
                                              ? Colors.orange
                                              : Colors.green)),
                                  TextSpan(
                                      text: 'dan Anda ',
                                      style: mainBodyFont(context,
                                          type: FontBodyType.body5,
                                          textOpacity: 0.54)),
                                  TextSpan(
                                      text: model.privacyPhone
                                          ? 'Tidak Dapat '
                                          : 'Dapat ',
                                      style: mainBodyFont(
                                        context,
                                        type: FontBodyType.body5,
                                      ).copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: model.privacyPhone
                                              ? Colors.orange
                                              : Colors.green)),
                                  TextSpan(
                                      text:
                                          'dihubungi secara langsung oleh pengguna lain. ',
                                      style: mainBodyFont(context,
                                          type: FontBodyType.body5,
                                          textOpacity: 0.54)),
                                ]),
                              ))),
                      SizedBox(
                        width: margin4,
                      ),
                      CupertinoSwitch(
                          value: model.privacyPhone,
                          onChanged: (value) {
                            model.onChangePrivasi(value);
                          })
                    ],
                  ),
                  SizedBox(
                    height: margin24,
                  ),
                  TitleWithWidget(
                    title: 'Bio',
                    child: CustomTextfield(
                      hintText: 'Tulis Sesuatu..',
                      maxLines: 4,
                      controller: model.bioController,
                    ),
                  ),
                  SizedBox(
                    height: margin24,
                  ),
                  TitleWithWidget(
                    title: 'Provinsi',
                    isRequired: true,
                    validation: model.provinceValidation,
                    child: BlocBuilder<FetchCubit, FetchState>(
                        bloc: model.provinceCubit,
                        builder: (context, state) {
                          if (state is ProvinceLoaded) {
                            return CustomDropdown(
                              hintText: 'Provinsi',
                              onTap: () {
                                model.onPickProvince(context, state.data);
                              },
                              data: model.idProvince == null
                                  ? null
                                  : state.data[model.idProvince],
                            );
                          } else if (state is FetchLoading) {
                            return CircularProgressIndicator(
                              color: Theme.of(context).primaryColor,
                            );
                          } else {
                            return Container();
                          }
                        }),
                  ),
                  model.idProvince == null
                      ? Container()
                      : Container(
                          margin: EdgeInsets.only(top: margin24),
                          child: TitleWithWidget(
                              title: 'Kota',
                              isRequired: true,
                              validation: model.cityValidation,
                              child: BlocBuilder<FetchCubit, FetchState>(
                                  bloc: model.cityCubit,
                                  builder: (context, state) {
                                    if (state is CityLoaded) {
                                      return CustomDropdown(
                                        hintText: 'Kota',
                                        onTap: () {
                                          model.onPickCity(context, state.data);
                                        },
                                        data: model.idCity == null
                                            ? null
                                            : state.data[model.idCity],
                                      );
                                    } else if (state is FetchLoading) {
                                      return CircularProgressIndicator(
                                        color: Theme.of(context).primaryColor,
                                      );
                                    } else {
                                      return Container();
                                    }
                                  })),
                        ),
                  model.idCity == null
                      ? Container()
                      : Container(
                          margin: EdgeInsets.only(top: margin24),
                          child: TitleWithWidget(
                              title: 'Kecamatan',
                              isRequired: true,
                              validation: model.districtValidation,
                              child: BlocBuilder<FetchCubit, FetchState>(
                                  bloc: model.districtCubit,
                                  builder: (context, state) {
                                    if (state is DistrictLoaded) {
                                      return CustomDropdown(
                                        hintText: 'Kecamatan',
                                        onTap: () {
                                          model.onPickDistrict(
                                              context, state.data);
                                        },
                                        data: model.idDistrict == null
                                            ? null
                                            : state.data[model.idDistrict],
                                      );
                                    } else if (state is FetchLoading) {
                                      return CircularProgressIndicator(
                                        color: Theme.of(context).primaryColor,
                                      );
                                    } else {
                                      return Container();
                                    }
                                  })),
                        ),
                  model.idDistrict == null
                      ? Container()
                      : Container(
                          margin: EdgeInsets.only(top: margin24),
                          child: TitleWithWidget(
                              title: 'Kelurahan',
                              validation: model.subDistrictValidation,
                              isRequired: true,
                              child: BlocBuilder<FetchCubit, FetchState>(
                                  bloc: model.villageCubit,
                                  builder: (context, state) {
                                    if (state is VillageLoaded) {
                                      return CustomDropdown(
                                        hintText: 'Kelurahan',
                                        onTap: () {
                                          model.onPickVillage(
                                              context, state.data);
                                        },
                                        data: model.idVillage == null
                                            ? null
                                            : state.data[model.idVillage],
                                      );
                                    } else if (state is FetchLoading) {
                                      return CircularProgressIndicator(
                                        color: Theme.of(context).primaryColor,
                                      );
                                    } else {
                                      return Container();
                                    }
                                  })),
                        ),
                  SizedBox(
                    height: margin24,
                  ),
                  TitleWithWidget(
                    title: 'Alamat',
                    validation: model.addressValidation,
                    isRequired: true,
                    child: CustomTextfield(
                      hintText: 'Alamat Anda',
                      onChanged: (value) {
                        model.onAddressValidation(value);
                      },
                      maxLines: 4,
                      controller: model.addressController,
                    ),
                  ),
                  SizedBox(
                    height: margin24,
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Checkbox(
                  value: model.isAgree,
                  onChanged: (value) {
                    model.onChangeAgree(value!);
                  },
                  activeColor: Theme.of(context).primaryColor,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4)),
                ),
                Expanded(
                    child: RichText(
                  text: TextSpan(children: [
                    TextSpan(
                        text: 'Dengan ini Anda menyatakan setuju dengan ',
                        style: mainBodyFont(context,
                            textOpacity: 0.54, type: FontBodyType.body5)),
                    TextSpan(
                        text: 'Ketentuan Layanan ',
                        style: mainBody5.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).primaryColor)),
                    TextSpan(
                        text:
                            'yang diperlukan untuk menggunakan layanan menjadi penjual',
                        style: mainBodyFont(context,
                            textOpacity: 0.54, type: FontBodyType.body5)),
                  ]),
                )),
                SizedBox(
                  width: margin16,
                ),
              ],
            ),
            model.agreeValidation == null
                ? Container()
                : Container(
                    margin: EdgeInsets.only(top: margin8),
                    child: Text(
                      model.agreeValidation!,
                      style: mainBody5.copyWith(color: Colors.red),
                    ),
                  ),
            SizedBox(
              height: margin40,
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: margin16),
              child: CustomButton(
                title: 'Simpan',
                onTap: () {
                  model.onSaveProfile(context);
                },
              ),
            ),
            SizedBox(
              height: margin40,
            ),
          ],
        ),
      ));
    });
  }
}
