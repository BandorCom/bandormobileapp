import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:flutter/material.dart';

class FailedDataWidget extends StatelessWidget {
  final Function onRetry;
  final bool isHorizontal;
  final double? customSizeIllustration;
  const FailedDataWidget(
      {super.key,
      this.isHorizontal = false,
      this.customSizeIllustration,
      required this.onRetry});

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
                child: Image.asset('assets/crash_illustration.png'),
              ),
            ),
          ),
          Text(
            Languages.of(context).failedFetchData,
            textAlign: TextAlign.center,
            style: mainBodyFont(context, textOpacity: 0.54),
          ),
          SizedBox(
            height: margin24,
          ),
          GestureDetector(
            onTap: () {
              onRetry();
            },
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: margin24),
              padding: EdgeInsets.symmetric(vertical: margin24 / 2),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Theme.of(context).primaryColor),
              alignment: Alignment.center,
              child: Text(
                Languages.of(context).tryAgain,
                style: mainBody4.copyWith(
                    color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          SizedBox(
            height: margin24,
          ),
        ],
      ),
    );
  }
}
