import 'package:bandar_motor/app/address/address_list_page.dart';
import 'package:bandar_motor/app/order/my_order_page.dart';
import 'package:bandar_motor/app/order/order_list_page.dart';
import 'package:bandar_motor/app/profile/bank_form_page.dart';
import 'package:bandar_motor/app/profile/pages/my_product/my_product_page.dart';
import 'package:bandar_motor/app/profile/password_change_page.dart';
import 'package:bandar_motor/app/profile/privacy_policy_page.dart';
import 'package:bandar_motor/app/profile/profile_detail_page.dart';
import 'package:bandar_motor/app/profile/seller_form_page.dart';
import 'package:bandar_motor/app/profile/widgets/profile_item_widget.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_cubit.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_state.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/profile_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/balance_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/bank_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/order_count_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/seller_order_cubit.dart';
import 'package:bandar_motor/shared/cubits/theme_cubit/theme_cubit.dart';
import 'package:bandar_motor/shared/cubits/theme_cubit/theme_state.dart';
import 'package:bandar_motor/shared/functions/currency_formater.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/functions/yes_or_no_dialog.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfilePage extends StatelessWidget {
  final Function onLogout;
  const ProfilePage({super.key, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, AuthState>(
        bloc: BlocProvider.of<ProfileCubit>(context),
        builder: (context, authState) {
          if (authState is ProfileLoaded) {
            return Column(
              children: [
                Expanded(
                    child: ListView(
                  padding: EdgeInsets.symmetric(horizontal: margin16),
                  children: [
                    SizedBox(
                      height: MediaQuery.of(context).padding.top + margin16,
                    ),
                    Column(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isDarkTheme(context)
                                  ? Colors.white12
                                  : Colors.black12,
                              image: DecorationImage(
                                  image: NetworkImage(authState.data.avatar))),
                        ),
                        SizedBox(
                          height: margin8,
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                              vertical: margin4, horizontal: margin16),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: authState.data.role == 'user'
                                  ? Colors.orange
                                  : Colors.green),
                          child: Text(
                            authState.data.role == 'user'
                                ? Languages.of(context).user
                                : Languages.of(context).seller,
                            style: mainBody4.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.white),
                          ),
                        ),
                        Center(
                          child: Text(authState.data.name,
                              style: mainBodyFont(context,
                                      type: FontBodyType.body2)
                                  .copyWith(fontWeight: FontWeight.bold)),
                        ),
                        Center(
                          child: Text(
                            authState.data.email,
                            style:
                                mainBodyFont(context, type: FontBodyType.body4)
                                    .copyWith(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: margin16,
                        ),
                        Text(
                          'Pesanan Saya',
                          style: mainBodyFont(context, type: FontBodyType.body3)
                              .copyWith(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(
                          height: margin8,
                        ),
                        BlocBuilder<OrderCountCubit, FetchState>(
                            bloc: BlocProvider.of<OrderCountCubit>(context),
                            builder: (context, stateOrder) {
                              if (stateOrder is FetchLoading) {
                                return Center(
                                    child: CircularProgressIndicator(
                                  color: Theme.of(context).primaryColor,
                                ));
                              } else if (stateOrder is OrderCountLoaded) {
                                // return GestureDetector(
                                //   onTap: () {
                                //     Navigator.push(
                                //         context,
                                //         MaterialPageRoute(
                                //             builder: (_) =>
                                //                 const OrderListPage()));
                                //   },
                                //   child: Container(
                                //     decoration: BoxDecoration(
                                //         border: Border(
                                //             bottom: BorderSide(
                                //                 color: isDarkTheme(context)
                                //                     ? Colors.white10
                                //                     : Colors.black12))),
                                //     padding: EdgeInsets.only(
                                //         top: margin16, bottom: margin24 / 2),
                                //     child: Row(
                                //       children: [
                                //         Icon(
                                //           Icons.view_list_sharp,
                                //           color: isDarkTheme(context)
                                //               ? Colors.white54
                                //               : Colors.black54,
                                //         ),
                                //         SizedBox(
                                //           width: margin8,
                                //         ),
                                //         Expanded(
                                //             child: Text(
                                //           'Pesanan Saya',
                                //           style: mainBodyFont(context,
                                //               type: FontBodyType.body5),
                                //         )),
                                //         SizedBox(
                                //           width: margin8,
                                //         ),
                                //         stateOrder.data.totalData > 0
                                //             ? Container(
                                //                 padding:
                                //                     const EdgeInsets.all(6),
                                //                 decoration: const BoxDecoration(
                                //                     shape: BoxShape.circle,
                                //                     color: Colors.red),
                                //                 child: Text(
                                //                   stateOrder.data.totalData
                                //                       .toString(),
                                //                   style: mainBody5.copyWith(
                                //                       color: Colors.white),
                                //                 ),
                                //               )
                                //             : Container(),
                                //         SizedBox(
                                //           width: margin8,
                                //         ),
                                //         Icon(Icons.arrow_forward_ios_rounded,
                                //             color: isDarkTheme(context)
                                //                 ? Colors.white54
                                //                 : Colors.black54,
                                //             size: 16)
                                //       ],
                                //     ),
                                //   ),
                                // );
                                return Row(
                                  children: List.generate(4, (index) {
                                    int totalCount = index == 0
                                        ? 0
                                        : index == 1
                                            ? stateOrder.data.tobePrepared
                                            : index == 2
                                                ? stateOrder.data.tobeDelivered
                                                : stateOrder.data.delivered;

                                    return Flexible(
                                      flex: 1,
                                      child: GestureDetector(
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (_) =>
                                                      const MyOrderPage()));
                                        },
                                        child: SizedBox(
                                          width: double.infinity,
                                          child: Column(
                                            children: [
                                              Stack(
                                                children: [
                                                  Center(
                                                    child: FractionallySizedBox(
                                                      widthFactor: 0.3,
                                                      child: Container(
                                                        margin: EdgeInsets.only(
                                                            top: margin8,
                                                            right: margin4),
                                                        child: AspectRatio(
                                                          aspectRatio: 1,
                                                          child: SizedBox(
                                                            width:
                                                                double.infinity,
                                                            height:
                                                                double.infinity,
                                                            child: Icon(
                                                              index == 0
                                                                  ? Icons.wallet
                                                                  : index == 1
                                                                      ? Icons
                                                                          .playlist_add_check_rounded
                                                                      : index ==
                                                                              2
                                                                          ? Icons
                                                                              .motorcycle
                                                                          : Icons
                                                                              .check_box,
                                                              color: isDarkTheme(
                                                                      context)
                                                                  ? Colors.white
                                                                  : Colors
                                                                      .black87,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  totalCount > 0
                                                      ? Positioned(
                                                          top: 0,
                                                          right: margin8,
                                                          child: Container(
                                                            padding:
                                                                EdgeInsets.all(
                                                                    margin4),
                                                            decoration:
                                                                const BoxDecoration(
                                                                    shape: BoxShape
                                                                        .circle,
                                                                    color: Colors
                                                                        .red),
                                                            child: Text(
                                                              totalCount
                                                                  .toString(),
                                                              style: mainBody5
                                                                  .copyWith(
                                                                      color: Colors
                                                                          .white),
                                                            ),
                                                          ),
                                                        )
                                                      : Container()
                                                ],
                                              ),
                                              SizedBox(
                                                height: margin4,
                                              ),
                                              Text(
                                                index == 0
                                                    ? 'Belum Bayar'
                                                    : index == 1
                                                        ? 'Disiapkan'
                                                        : index == 2
                                                            ? 'Dikirim'
                                                            : 'Selesai',
                                                style: mainBodyFont(context,
                                                    type: FontBodyType.body5),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  }),
                                );
                              } else {
                                return Container();
                              }
                            }),
                        SizedBox(
                          height: margin16,
                        ),
                        Text(
                          Languages.of(context).sellerCenter,
                          style: mainBodyFont(context, type: FontBodyType.body3)
                              .copyWith(fontWeight: FontWeight.bold),
                        ),
                        authState.data.role == 'user'
                            ? ProfileItemWidget(
                                icons: Icons.sell,
                                title: Languages.of(context).becomeSeller,
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) =>
                                              const SellerFormPage()));
                                },
                                isLastData: true,
                              )
                            : Column(
                                children: [
                                  ProfileItemWidget(
                                    icons: Icons.warehouse,
                                    title: Languages.of(context).myProduct,
                                    isLastData: false,
                                    onTap: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (_) =>
                                                  const MyProductPage()));
                                    },
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (_) =>
                                                  const OrderListPage()));
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                          border: Border(
                                              bottom: BorderSide(
                                                  color: isDarkTheme(context)
                                                      ? Colors.white10
                                                      : Colors.black12))),
                                      padding: EdgeInsets.only(
                                          top: margin16, bottom: margin24 / 2),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.wallet,
                                            color: isDarkTheme(context)
                                                ? Colors.white54
                                                : Colors.black54,
                                          ),
                                          SizedBox(
                                            width: margin8,
                                          ),
                                          Expanded(
                                              child: Text(
                                            'Saldo Penjual',
                                            style: mainBodyFont(context,
                                                type: FontBodyType.body5),
                                          )),
                                          SizedBox(
                                            width: margin8,
                                          ),
                                          BlocBuilder<BalanceCubit, FetchState>(
                                              bloc:
                                                  BlocProvider.of<BalanceCubit>(
                                                      context),
                                              builder: (context, stateBalance) {
                                                if (stateBalance
                                                    is BalanceLoaded) {
                                                  return Container(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            vertical: margin4,
                                                            horizontal:
                                                                margin24 / 2),
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8),
                                                        color: Theme.of(context)
                                                            .primaryColor),
                                                    child: Text(
                                                      moneyChanger(
                                                        stateBalance.data,
                                                      ),
                                                      style: mainBody5.copyWith(
                                                          color: Colors.white),
                                                    ),
                                                  );
                                                } else if (stateBalance
                                                    is FetchLoading) {
                                                  return SizedBox(
                                                    width: 20,
                                                    height: 20,
                                                    child:
                                                        CircularProgressIndicator(
                                                      color: Theme.of(context)
                                                          .primaryColor,
                                                    ),
                                                  );
                                                } else {
                                                  return GestureDetector(
                                                    onTap: () {
                                                      BlocProvider.of<
                                                                  BalanceCubit>(
                                                              context)
                                                          .onLoadDataBalance(
                                                              context);
                                                    },
                                                    child: Text(
                                                      'Coba Lagi',
                                                      style: mainBody5.copyWith(
                                                          color: Colors.orange),
                                                    ),
                                                  );
                                                }
                                              })
                                        ],
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (_) =>
                                                  const OrderListPage()));
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                          border: Border(
                                              bottom: BorderSide(
                                                  color: isDarkTheme(context)
                                                      ? Colors.white10
                                                      : Colors.black12))),
                                      padding: EdgeInsets.only(
                                          top: margin16, bottom: margin24 / 2),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.list_alt_rounded,
                                            color: isDarkTheme(context)
                                                ? Colors.white54
                                                : Colors.black54,
                                          ),
                                          SizedBox(
                                            width: margin8,
                                          ),
                                          Expanded(
                                              child: Text(
                                            'Pesanan Produk',
                                            style: mainBodyFont(context,
                                                type: FontBodyType.body5),
                                          )),
                                          SizedBox(
                                            width: margin8,
                                          ),
                                          BlocBuilder<SellerOrderCubit,
                                                  FetchState>(
                                              bloc: BlocProvider.of<
                                                  SellerOrderCubit>(context),
                                              builder: (context, state) {
                                                if (state
                                                    is SellerOrderLoaded) {
                                                  if (state.data.isNotEmpty) {
                                                    return Container(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              6),
                                                      decoration:
                                                          const BoxDecoration(
                                                              shape: BoxShape
                                                                  .circle,
                                                              color:
                                                                  Colors.red),
                                                      child: Text(
                                                        state.data.length
                                                            .toString(),
                                                        style:
                                                            mainBody5.copyWith(
                                                                color: Colors
                                                                    .white),
                                                      ),
                                                    );
                                                  }
                                                }

                                                return Icon(
                                                    Icons
                                                        .arrow_forward_ios_rounded,
                                                    color: isDarkTheme(context)
                                                        ? Colors.white54
                                                        : Colors.black54,
                                                    size: 16);
                                              })
                                        ],
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      FetchState state =
                                          BlocProvider.of<BankCubit>(context)
                                              .state;
                                      if (state is BankDataLoaded) {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (_) => BankFormPage(
                                                      data: state.data,
                                                    )));
                                      } else if (state is FetchLoading) {
                                        showSnackbar(context,
                                            title: 'Data Rekening Bank',
                                            message: 'Mohon Tunggu',
                                            customColor: Colors.orange);
                                      } else {
                                        BlocProvider.of<BankCubit>(context)
                                            .onLoadDataBank(context);
                                      }
                                    },
                                    child: Container(
                                      padding: EdgeInsets.only(
                                          top: margin16, bottom: margin24 / 2),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.book,
                                            color: isDarkTheme(context)
                                                ? Colors.white54
                                                : Colors.black54,
                                          ),
                                          SizedBox(
                                            width: margin8,
                                          ),
                                          Expanded(
                                              child: Text(
                                            'Data Rekening Bank',
                                            style: mainBodyFont(context,
                                                type: FontBodyType.body5),
                                          )),
                                          SizedBox(
                                            width: margin8,
                                          ),
                                          BlocBuilder<BankCubit, FetchState>(
                                              bloc: BlocProvider.of<BankCubit>(
                                                  context),
                                              builder: (context, stateBank) {
                                                if (stateBank is FetchLoading) {
                                                  return SizedBox(
                                                    width: 20,
                                                    child:
                                                        CircularProgressIndicator(
                                                      color: Theme.of(context)
                                                          .primaryColor,
                                                    ),
                                                  );
                                                } else if (stateBank
                                                    is BankDataLoaded) {
                                                  if (stateBank.data == null) {
                                                    return const Icon(
                                                        Icons.info,
                                                        color: Colors.orange,
                                                        size: 20);
                                                  } else {
                                                    return Icon(
                                                        Icons
                                                            .arrow_forward_ios_rounded,
                                                        color:
                                                            isDarkTheme(context)
                                                                ? Colors.white54
                                                                : Colors
                                                                    .black54,
                                                        size: 16);
                                                  }
                                                } else {
                                                  return const Icon(
                                                    Icons.refresh,
                                                    color: Colors.orange,
                                                    size: 16,
                                                  );
                                                }
                                              })
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                        SizedBox(
                          height: margin16,
                        ),
                        Text(
                          Languages.of(context).account,
                          style: mainBodyFont(context, type: FontBodyType.body3)
                              .copyWith(fontWeight: FontWeight.bold),
                        ),
                        ProfileItemWidget(
                          icons: Icons.account_circle,
                          title: Languages.of(context).detailProfile,
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const ProfileDetailPage()));
                          },
                        ),
                        ProfileItemWidget(
                          icons: Icons.location_on,
                          title: 'Alamat Saya',
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const AddressListPage()));
                          },
                        ),
                        ProfileItemWidget(
                          icons: Icons.lock,
                          title: authState.data.password
                              ? Languages.of(context).changePassword
                              : Languages.of(context).createPassword,
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => PasswordChangePage(
                                          isChangePassword:
                                              authState.data.password,
                                        )));
                          },
                        ),
                        ProfileItemWidget(
                          icons: Icons.delete,
                          title: Languages.of(context).deleteAccount,
                          isLastData: true,
                          onTap: () {},
                        ),
                      ],
                    ),
                    SizedBox(
                      height: margin8,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(Languages.of(context).preferensi,
                            style:
                                mainBodyFont(context, type: FontBodyType.body3)
                                    .copyWith(fontWeight: FontWeight.bold)),
                        Container(
                          padding: EdgeInsets.only(
                              top: margin16, bottom: margin24 / 2),
                          decoration: BoxDecoration(
                              border: Border(
                                  bottom: BorderSide(
                                      color: isDarkTheme(context)
                                          ? Colors.white12
                                          : Colors.black12))),
                          child: Row(
                            children: [
                              Icon(
                                Icons.dark_mode,
                                color: isDarkTheme(context)
                                    ? Colors.white54
                                    : Colors.black54,
                              ),
                              SizedBox(
                                width: margin8,
                              ),
                              Expanded(
                                  child: Text(
                                Languages.of(context).darkMode,
                                style: mainBodyFont(context,
                                    type: FontBodyType.body5),
                              )),
                              SizedBox(
                                width: margin8,
                              ),
                              BlocBuilder<ThemeCubit, ThemeState>(
                                  bloc: BlocProvider.of<ThemeCubit>(context),
                                  builder: (context, state) {
                                    return CupertinoSwitch(
                                        value: state is DarkThemeState,
                                        onChanged: (value) {
                                          BlocProvider.of<ThemeCubit>(context)
                                              .onChangeTheme(
                                                  (state is! DarkThemeState));
                                        });
                                  })
                            ],
                          ),
                        ),
                        ProfileItemWidget(
                          icons: Icons.translate,
                          title: Languages.of(context).language,
                          isLastData: true,
                          onTap: () async {
                            // int? result = await modalBottomSheetWithSearch(
                            //     context,
                            //     title: Languages.of(context).language,
                            //     data: [
                            //       Languages.of(context).indonesia,
                            //       Languages.of(context).english,
                            //     ]);

                            // if (result != null && context.mounted) {
                            //   final languageChange =
                            //       Provider.of<LanguageProvider>(context,
                            //           listen: false);
                            //   languageChange.language =
                            //       result == 0 ? 'id' : 'en';
                            // }
                            showSnackbar(context,
                                title: 'Ganti Bahasa',
                                message: 'Akan segera hadir',
                                customColor: Theme.of(context).primaryColor);
                          },
                        ),
                      ],
                    ),
                    SizedBox(
                      height: margin8,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          Languages.of(context).others,
                          style: mainBodyFont(context, type: FontBodyType.body3)
                              .copyWith(fontWeight: FontWeight.bold),
                        ),
                        ProfileItemWidget(
                          icons: Icons.privacy_tip_rounded,
                          title: Languages.of(context).privacyPolicy,
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const PrivacyPolicyPage()));
                          },
                        ),
                        ProfileItemWidget(
                          icons: Icons.info,
                          title: Languages.of(context).aboutUs,
                          onTap: () {},
                        ),
                        ProfileItemWidget(
                          icons: Icons.call,
                          title: Languages.of(context).callUs,
                          onTap: () {},
                        ),
                        ProfileItemWidget(
                          icons: Icons.logout,
                          title: Languages.of(context).logout,
                          onTap: () {
                            yesOrNoDialog(
                              context,
                              title: Languages.of(context).logout,
                              desc: Languages.of(context).confirmLogout,
                            ).then((value) {
                              if (value) {
                                BlocProvider.of<AuthCubit>(context)
                                    .logoutSession(context);
                                onLogout();
                              }
                            });
                          },
                          isLastData: true,
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 110,
                    )
                  ],
                ))
              ],
            );
          }
          return Container();
        });
  }
}
