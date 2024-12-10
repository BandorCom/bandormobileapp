import 'package:bandar_motor/app/profile/viewmodel/profile_edit_vm.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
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
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

class ProfileEditPage extends StatelessWidget {
  const ProfileEditPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ProfileEditVM>.reactive(viewModelBuilder: () {
      return ProfileEditVM();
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
                    Languages.of(context).updateProfile,
                    style: mainBodyFont(context, type: FontBodyType.body1)
                        .copyWith(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: margin32,
                  ),
                  Center(
                    child: GestureDetector(
                      onTap: () {
                        model.onPickPhoto(context);
                      },
                      child: Stack(
                        children: [
                          Container(
                            width: 120,
                            height: 120,
                            decoration: model.selectedAvatar == null
                                ? BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isDarkTheme(context)
                                        ? Colors.white12
                                        : Colors.black12,
                                    image: DecorationImage(
                                        image:
                                            NetworkImage(model.currentAvatar),
                                        fit: BoxFit.cover))
                                : BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isDarkTheme(context)
                                        ? Colors.white12
                                        : Colors.black12,
                                    image: DecorationImage(
                                        image: FileImage(model.selectedAvatar!),
                                        fit: BoxFit.cover)),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Theme.of(context).primaryColor,
                                border:
                                    Border.all(color: Colors.white, width: 2),
                              ),
                              alignment: Alignment.center,
                              child: const Icon(
                                Icons.camera_alt,
                                size: 18,
                                color: Colors.white,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: margin24,
                  ),
                  Text(
                    Languages.of(context).userInformation,
                    style: mainBodyFont(context, type: FontBodyType.body3)
                        .copyWith(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: margin16,
                  ),
                  TitleWithWidget(
                    title: Languages.of(context).name,
                    isRequired: true,
                    validation: model.nameValidation,
                    child: CustomTextfield(
                      hintText: Languages.of(context).name,
                      controller: model.nameController,
                      onChanged: (value) {
                        model.onNameValidation(context, value);
                      },
                    ),
                  ),
                  SizedBox(
                    height: margin24,
                  ),
                  TitleWithWidget(
                    title: Languages.of(context).phoneNumber,
                    isRequired: true,
                    validation: model.phoneValidation,
                    child: CustomTextfield(
                      hintText: '8123456789',
                      controller: model.phoneController,
                      onChanged: (value) {
                        model.onPhoneValidation(context, value);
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
                              title: Languages.of(context).privacyPhoneNumber,
                              child: RichText(
                                text: TextSpan(children: [
                                  TextSpan(
                                      text:
                                          Languages.of(context).phonePrivacy[0],
                                      style: mainBodyFont(context,
                                          type: FontBodyType.body5,
                                          textOpacity: 0.54)),
                                  TextSpan(
                                      text: model.privacyPhone
                                          ? Languages.of(context)
                                              .phonePrivacy[1]
                                          : Languages.of(context)
                                              .phonePrivacy[2],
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
                                          Languages.of(context).phonePrivacy[3],
                                      style: mainBodyFont(context,
                                          type: FontBodyType.body5,
                                          textOpacity: 0.54)),
                                  TextSpan(
                                      text: model.privacyPhone
                                          ? Languages.of(context)
                                              .phonePrivacy[4]
                                          : Languages.of(context)
                                              .phonePrivacy[5],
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
                                          Languages.of(context).phonePrivacy[6],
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
                    title: Languages.of(context).gender,
                    child: Row(
                      children: [
                        Expanded(
                            child: GestureDetector(
                          onTap: () {
                            model.onChangeGender(true);
                          },
                          child: Container(
                              padding:
                                  EdgeInsets.symmetric(vertical: margin24 / 2),
                              decoration: BoxDecoration(
                                  color: model.gender
                                      ? Theme.of(context).primaryColor
                                      : Colors.transparent,
                                  border: Border.all(
                                      color: model.gender
                                          ? Theme.of(context).primaryColor
                                          : isDarkTheme(context)
                                              ? Colors.white38
                                              : Colors.black38),
                                  borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(8),
                                      bottomLeft: Radius.circular(8))),
                              alignment: Alignment.center,
                              child: Text(
                                Languages.of(context).male,
                                style: mainBodyFont(context).copyWith(
                                    color: model.gender
                                        ? Colors.white
                                        : isDarkTheme(context)
                                            ? Colors.white54
                                            : Colors.black54),
                              )),
                        )),
                        Expanded(
                            child: GestureDetector(
                          onTap: () {
                            model.onChangeGender(false);
                          },
                          child: Container(
                              padding:
                                  EdgeInsets.symmetric(vertical: margin24 / 2),
                              decoration: BoxDecoration(
                                  color: !model.gender
                                      ? Theme.of(context).primaryColor
                                      : Colors.transparent,
                                  border: Border.all(
                                      color: !model.gender
                                          ? Theme.of(context).primaryColor
                                          : isDarkTheme(context)
                                              ? Colors.white38
                                              : Colors.black38),
                                  borderRadius: const BorderRadius.only(
                                      topRight: Radius.circular(8),
                                      bottomRight: Radius.circular(8))),
                              alignment: Alignment.center,
                              child: Text(
                                Languages.of(context).female,
                                style: mainBodyFont(context).copyWith(
                                    color: !model.gender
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
                    height: margin24,
                  ),
                  TitleWithWidget(
                    title: Languages.of(context).birthDate,
                    child: CustomDropdown(
                      onTap: () {
                        model.onPickBirthDate(context);
                      },
                      data: model.selectedBirthDate == null
                          ? null
                          : DateFormat('dd/MM/yyyy')
                              .format(model.selectedBirthDate!),
                      hintText: Languages.of(context).birthDate,
                      customIcon: Icons.date_range,
                    ),
                  ),
                  SizedBox(
                    height: margin24,
                  ),
                  TitleWithWidget(
                    title: Languages.of(context).bio,
                    child: CustomTextfield(
                      hintText: '${Languages.of(context).writeSomething}..',
                      maxLines: 4,
                      controller: model.bioController,
                    ),
                  ),
                  SizedBox(
                    height: margin24,
                  ),
                  Text(
                    Languages.of(context).userLocation,
                    style: mainBodyFont(context, type: FontBodyType.body3)
                        .copyWith(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: margin16,
                  ),
                  TitleWithWidget(
                    title: Languages.of(context).province,
                    isRequired: true,
                    validation: model.provinceValidation,
                    child: BlocBuilder<FetchCubit, FetchState>(
                        bloc: model.provinceCubit,
                        builder: (context, state) {
                          if (state is ProvinceLoaded) {
                            return CustomDropdown(
                              hintText: Languages.of(context).province,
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
                              title: Languages.of(context).city,
                              isRequired: true,
                              validation: model.cityValidation,
                              child: BlocBuilder<FetchCubit, FetchState>(
                                  bloc: model.cityCubit,
                                  builder: (context, state) {
                                    if (state is CityLoaded) {
                                      return CustomDropdown(
                                        hintText: Languages.of(context).city,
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
                              title: Languages.of(context).district,
                              isRequired: true,
                              validation: model.districtValidation,
                              child: BlocBuilder<FetchCubit, FetchState>(
                                  bloc: model.districtCubit,
                                  builder: (context, state) {
                                    if (state is DistrictLoaded) {
                                      return CustomDropdown(
                                        hintText:
                                            Languages.of(context).district,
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
                              title: Languages.of(context).subdistrict,
                              validation: model.subDistrictValidation,
                              isRequired: true,
                              child: BlocBuilder<FetchCubit, FetchState>(
                                  bloc: model.villageCubit,
                                  builder: (context, state) {
                                    if (state is VillageLoaded) {
                                      return CustomDropdown(
                                        hintText:
                                            Languages.of(context).subdistrict,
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
                    title: Languages.of(context).address,
                    child: CustomTextfield(
                      hintText: Languages.of(context).address,
                      maxLines: 4,
                      controller: model.addressController,
                    ),
                  ),
                  SizedBox(
                    height: margin40,
                  ),
                  CustomButton(
                    title: Languages.of(context).save,
                    onTap: () {
                      model.onSaveProfile(context);
                    },
                  )
                ],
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
