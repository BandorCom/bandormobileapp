import 'package:bandar_motor/app/cart/cart_page.dart';
import 'package:bandar_motor/app/cart/cubits/cart_cubit.dart';
import 'package:bandar_motor/app/cart/cubits/cart_state.dart';
import 'package:bandar_motor/shared/functions/login_required.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartWidget {
  static Widget buildCartWidget(BuildContext context, {required Widget child}) {
    return BlocBuilder<CartCubit, CartState>(
        bloc: BlocProvider.of<CartCubit>(context),
        builder: (context, state) {
          return GestureDetector(
            onTap: () {
              loginRequired(context, onLoggedIn: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const CartPage()));
              });
            },
            child: Stack(
              children: [
                Container(
                    margin: EdgeInsets.only(top: margin4, right: margin4),
                    child: child),
                state is CartLoaded
                    ? state.data.isEmpty
                        ? Container()
                        : Positioned(
                            top: 0,
                            right: 0,
                            child: Container(
                              padding: EdgeInsets.all(margin4),
                              decoration: const BoxDecoration(
                                  shape: BoxShape.circle, color: Colors.red),
                              child: Text(
                                state.data.length.toString(),
                                style: mainBody6.copyWith(color: Colors.white),
                              ),
                            ),
                          )
                    : Container()
              ],
            ),
          );
        });
  }
}
