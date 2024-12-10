import 'dart:io';

import 'package:bandar_motor/app/address/address_list_page.dart';
import 'package:bandar_motor/app/home/viewmodel/beranda_vm.dart';
import 'package:bandar_motor/app/home/viewmodel/home_vm.dart';
import 'package:bandar_motor/app/home/widgets/bottom_navigation_item_widget.dart';
import 'package:bandar_motor/app/product/product_form/product_form_page.dart';
import 'package:bandar_motor/app/profile/seller_form_page.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_state.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/profile_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/address_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/functions/login_required.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

class BottomNavigationWidget extends StatelessWidget {
  final HomeVM model;
  const BottomNavigationWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 20),
              height: 60,
              width: double.infinity,
              decoration: BoxDecoration(
                color: isDarkTheme(context) ? Colors.black : Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.4),
                    blurRadius: 8,
                    offset: const Offset(1, -1), // Shadow position
                  ),
                ],
              ),
              child: Row(
                children: [
                  BottomNavigationItemWidget(
                    activeIndex: model.selectedIndex,
                    index: 0,
                    onTap: (value) {
                      model.onChangeIndex(context, value);
                    },
                    title: Languages.of(context).home,
                    titleIcon: 'home-icon-silhouette.png',
                  ),
                  BottomNavigationItemWidget(
                    activeIndex: model.selectedIndex,
                    index: 1,
                    onTap: (value) {
                      model.onChangeIndex(context, value);
                    },
                    title: Languages.of(context).favourite,
                    titleIcon: 'favourite.png',
                  ),
                  const Flexible(
                    flex: 1,
                    child: SizedBox(
                      width: double.infinity,
                    ),
                  ),
                  BottomNavigationItemWidget(
                    activeIndex: model.selectedIndex,
                    index: 2,
                    onTap: (value) {
                      model.onChangeIndex(context, value);
                    },
                    title: Languages.of(context).chats,
                    titleIcon: 'chat.png',
                  ),
                  BottomNavigationItemWidget(
                    activeIndex: model.selectedIndex,
                    index: 3,
                    onTap: (value) {
                      model.onChangeIndex(context, value);
                    },
                    title: Languages.of(context).profile,
                    titleIcon: 'user.png',
                  ),
                ],
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              left: 0,
              child: Center(
                child: Stack(
                  children: [
                    Container(
                      width: 80,
                      height: 60,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Theme.of(context)
                                  .primaryColor
                                  .withOpacity(0.4),
                              blurRadius: 10,
                              offset: const Offset(1, 1), // Shadow position
                            ),
                          ],
                          color: Theme.of(context).primaryColor),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 30,
                            height: 30,
                            child: ImageIcon(
                              AssetImage(model.selectedCategory ==
                                      CategoryTypeEnum.bike
                                  ? 'assets/motorcycle.png'
                                  : model.selectedCategory ==
                                          CategoryTypeEnum.sparepart
                                      ? 'assets/spare-parts.png'
                                      : 'assets/jacket.png'),
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            Languages.of(context).sell,
                            style: mainBody5.copyWith(color: Colors.white),
                          )
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        loginRequired(context, onLoggedIn: () {
                          AuthState state =
                              BlocProvider.of<ProfileCubit>(context).state;
                          if (state is ProfileLoaded) {
                            if (state.data.role == 'user') {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const SellerFormPage()));
                            } else {
                              FetchState state =
                                  BlocProvider.of<AddressCubit>(context).state;
                              if (state is AddressListLoaded) {
                                if (state.origin == null) {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) => const AddressListPage(
                                                preloadIndex: 1,
                                              )));
                                  showSnackbar(context,
                                      title: 'Alamat Pengiriman',
                                      message:
                                          'Mohon untuk menyimpan data alamat pengiriman terlebih dahulu',
                                      customColor: Colors.orange);
                                } else {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) =>
                                              const ProductFormPage()));
                                }
                              } else {
                                BlocProvider.of<AddressCubit>(context)
                                    .onLoadDataAddress(context);
                                showSnackbar(context,
                                    title: 'Pengecekan Data',
                                    message: 'Mohon tunggu beberapa saat',
                                    customColor: Colors.green);
                              }
                            }
                          }
                        });
                      },
                      child: Shimmer.fromColors(
                        baseColor: Colors.black12,
                        highlightColor: Colors.white54,
                        child: Container(
                          width: 80,
                          height: 60,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Theme.of(context).primaryColor),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
        Container(
          width: double.infinity,
          height: Platform.isIOS ? MediaQuery.of(context).padding.bottom : 0,
          color: isDarkTheme(context) ? Colors.black : Colors.white,
        ),
      ],
    );
  }
}
