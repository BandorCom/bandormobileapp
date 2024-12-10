import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class LoadingWidget {
  static Widget loadingWidget(BuildContext context, {required Widget child}) {
    return Shimmer.fromColors(
        baseColor: isDarkTheme(context) ? Colors.white24 : Colors.black26,
        highlightColor: isDarkTheme(context) ? Colors.white60 : Colors.black54,
        child: child);
  }
}
