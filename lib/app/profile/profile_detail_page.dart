import 'package:bandar_motor/app/profile/password_change_page.dart';
import 'package:bandar_motor/app/profile/viewmodel/profile_detail_vm.dart';
import 'package:bandar_motor/app/profile/profile_edit_page.dart';
import 'package:bandar_motor/app/profile/widgets/profile_detail_data_widget.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_state.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/profile_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class ProfileDetailPage extends StatelessWidget {
  const ProfileDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ProfileDetailVM>.reactive(viewModelBuilder: () {
      return ProfileDetailVM();
    }, onViewModelReady: (model) {
      model.onInitData(context);
    }, builder: (context, model, child) {
      return StatusbarWidget(
          child: Scaffold(
        body: BlocBuilder<ProfileCubit, AuthState>(
            bloc: BlocProvider.of<ProfileCubit>(context),
            builder: (context, state) {
              if (state is ProfileLoaded) {
                return ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    SizedBox(
                      height: MediaQuery.of(context).padding.top + margin24,
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: margin16),
                      alignment: Alignment.centerLeft,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: Icon(
                              Icons.arrow_back,
                              color: isDarkTheme(context)
                                  ? Colors.white
                                  : Colors.black87,
                            ),
                          ),
                          SizedBox(
                            height: margin8,
                          ),
                          Text(
                            Languages.of(context).profile,
                            style:
                                mainBodyFont(context, type: FontBodyType.body1)
                                    .copyWith(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(
                            height: margin32,
                          ),
                          Center(
                            child: Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isDarkTheme(context)
                                      ? Colors.white12
                                      : Colors.black12,
                                  image: DecorationImage(
                                      image: NetworkImage(state.data.avatar),
                                      fit: BoxFit.cover)),
                            ),
                          ),
                          SizedBox(
                            height: margin32,
                          ),
                          Text(
                            Languages.of(context).userInformation,
                            style: mainBodyFont(context)
                                .copyWith(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(
                            height: margin8,
                          ),
                          ProfileDetailDataWidget(
                            title: Languages.of(context).name,
                            data: state.data.name,
                          ),
                          ProfileDetailDataWidget(
                            title: Languages.of(context).gender,
                            data: state.data.gender == null
                                ? null
                                : state.data.gender == 'male'
                                    ? Languages.of(context).male
                                    : Languages.of(context).female,
                          ),
                          ProfileDetailDataWidget(
                            title: Languages.of(context).birthDate,
                            data: state.data.dateOfBirth,
                          ),
                          ProfileDetailDataWidget(
                            title: Languages.of(context).phoneNumber,
                            data: state.data.phone,
                          ),
                          ProfileDetailDataWidget(
                            title: Languages.of(context).privacyPhoneNumber,
                            customData: Container(
                              alignment: Alignment.centerLeft,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: margin4, horizontal: margin8),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: !state.data.private
                                        ? Colors.green
                                        : Colors.orange),
                                child: Text(
                                  state.data.private
                                      ? Languages.of(context).showPhoneNumber
                                      : Languages.of(context).hidePhoneNumber,
                                  style:
                                      mainBody5.copyWith(color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                          ProfileDetailDataWidget(
                            title: Languages.of(context).bio,
                            data: state.data.bio,
                            isLastData: true,
                          ),
                          SizedBox(
                            height: margin16,
                          ),
                          Text(
                            Languages.of(context).userLocation,
                            style: mainBodyFont(context)
                                .copyWith(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(
                            height: margin8,
                          ),
                          ProfileDetailDataWidget(
                            title: Languages.of(context).province,
                            data: state.data.provinceCode,
                            customData: state.data.provinceCode != null
                                ? BlocBuilder<FetchCubit, FetchState>(
                                    bloc: model.provinceCubit,
                                    builder: (context, stateLocation) {
                                      if (stateLocation is ProvinceLoaded) {
                                        return Text(
                                          stateLocation
                                              .data[state.data.provinceCode!],
                                          style: mainBodyFont(context,
                                                  type: FontBodyType.body5,
                                                  textOpacity: 1)
                                              .copyWith(
                                            fontStyle: FontStyle.normal,
                                          ),
                                        );
                                      } else if (stateLocation
                                          is FetchLoading) {
                                        return Container(
                                          alignment: Alignment.centerLeft,
                                          child: CircularProgressIndicator(
                                            color:
                                                Theme.of(context).primaryColor,
                                          ),
                                        );
                                      } else {
                                        return Container();
                                      }
                                    })
                                : null,
                          ),
                          ProfileDetailDataWidget(
                            title: Languages.of(context).city,
                            data: state.data.cityCode,
                            customData: state.data.cityCode != null
                                ? BlocBuilder<FetchCubit, FetchState>(
                                    bloc: model.cityCubit,
                                    builder: (context, stateLocation) {
                                      if (stateLocation is CityLoaded) {
                                        return Text(
                                          stateLocation
                                              .data[state.data.cityCode!],
                                          style: mainBodyFont(context,
                                                  type: FontBodyType.body5,
                                                  textOpacity: 1)
                                              .copyWith(
                                            fontStyle: FontStyle.normal,
                                          ),
                                        );
                                      } else if (stateLocation
                                          is FetchLoading) {
                                        return Container(
                                          alignment: Alignment.centerLeft,
                                          child: CircularProgressIndicator(
                                            color:
                                                Theme.of(context).primaryColor,
                                          ),
                                        );
                                      } else {
                                        return Container();
                                      }
                                    })
                                : null,
                          ),
                          ProfileDetailDataWidget(
                            title: Languages.of(context).district,
                            data: state.data.districtCode,
                            customData: state.data.districtCode != null
                                ? BlocBuilder<FetchCubit, FetchState>(
                                    bloc: model.districtCubit,
                                    builder: (context, stateLocation) {
                                      if (stateLocation is DistrictLoaded) {
                                        return Text(
                                          stateLocation
                                              .data[state.data.districtCode!],
                                          style: mainBodyFont(context,
                                                  type: FontBodyType.body5,
                                                  textOpacity: 1)
                                              .copyWith(
                                            fontStyle: FontStyle.normal,
                                          ),
                                        );
                                      } else if (stateLocation
                                          is FetchLoading) {
                                        return Container(
                                          alignment: Alignment.centerLeft,
                                          child: CircularProgressIndicator(
                                            color:
                                                Theme.of(context).primaryColor,
                                          ),
                                        );
                                      } else {
                                        return Container();
                                      }
                                    })
                                : null,
                          ),
                          ProfileDetailDataWidget(
                            title: Languages.of(context).subdistrict,
                            data: state.data.villageCode,
                            customData: state.data.villageCode != null
                                ? BlocBuilder<FetchCubit, FetchState>(
                                    bloc: model.villageCubit,
                                    builder: (context, stateLocation) {
                                      if (stateLocation is VillageLoaded) {
                                        return Text(
                                          stateLocation
                                              .data[state.data.villageCode!],
                                          style: mainBodyFont(context,
                                                  type: FontBodyType.body5,
                                                  textOpacity: 1)
                                              .copyWith(
                                            fontStyle: FontStyle.normal,
                                          ),
                                        );
                                      } else if (stateLocation
                                          is FetchLoading) {
                                        return Container(
                                          alignment: Alignment.centerLeft,
                                          child: CircularProgressIndicator(
                                            color:
                                                Theme.of(context).primaryColor,
                                          ),
                                        );
                                      } else {
                                        return Container();
                                      }
                                    })
                                : null,
                          ),
                          ProfileDetailDataWidget(
                            title: Languages.of(context).address,
                            data: state.data.address,
                            isLastData: true,
                          ),
                          SizedBox(
                            height: margin32,
                          ),
                          CustomButton(
                            title: Languages.of(context).updateProfile,
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const ProfileEditPage()));
                            },
                          ),
                          SizedBox(
                            height: margin16,
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>
                                          const PasswordChangePage()));
                            },
                            child: Container(
                              padding:
                                  EdgeInsets.symmetric(vertical: margin24 / 2),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                      color: Theme.of(context).primaryColor)),
                              alignment: Alignment.center,
                              child: Text(
                                Languages.of(context).changePassword,
                                style: mainBody4.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(context).primaryColor),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: margin40,
                          )
                        ],
                      ),
                    )
                  ],
                );
              } else {
                return Container();
              }
            }),
      ));
    });
  }
}
