import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:flutter/material.dart';

class NoDataWidget extends StatelessWidget {
  final bool isHorizontal;
  final double? customSizeIllustration;
  const NoDataWidget({
    super.key,
    this.isHorizontal = false,
    this.customSizeIllustration,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FractionallySizedBox(
            widthFactor: customSizeIllustration ?? 0.6,
            child: AspectRatio(
              aspectRatio: 1,
              child: SizedBox(
                width: double.infinity,
                height: double.infinity,
                child: Image.asset('assets/parking_illustration.png'),
              ),
            ),
          ),
          Text(
            Languages.of(context).dataNotFound,
            style: mainBodyFont(context, textOpacity: 0.54),
          ),
          SizedBox(
            height: margin24,
          ),
        ],
      ),
    );
  }
}
