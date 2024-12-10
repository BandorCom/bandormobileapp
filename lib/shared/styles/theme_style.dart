import 'package:flutter/material.dart';

Color primaryColor = const Color(0xff004643);
Color primaryDarkColor = const Color(0xff91afc9);
Color disablePrimaryColor = const Color(0xff9aa5ad);
Color secondaryColor = const Color(0xffD1AC00);
Color basicBackgroundColor = const Color(0xffffffff);
Color basicBackgroundDarkColor = const Color(0xff171818);

ThemeData lightTheme = ThemeData(
    cardColor: Colors.white,
    primaryColor: primaryColor,
    scaffoldBackgroundColor: Colors.white);

ThemeData darkTheme = ThemeData(
    primaryColor: primaryDarkColor,
    cardColor: const Color(0xff2e3030),
    scaffoldBackgroundColor: basicBackgroundDarkColor);

bool isDarkTheme(BuildContext context) {
  return Theme.of(context).scaffoldBackgroundColor == basicBackgroundDarkColor;
}
