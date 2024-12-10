import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:flutter/material.dart';

class SplitRow extends StatelessWidget {
  final String data;
  final String title;
  final Widget? dataCustom;
  final int? customTitleSize;
  final Color? customTitleColor;
  final Color? customColor;
  const SplitRow(
      {super.key,
      required this.data,
      required this.title,
      this.dataCustom,
      this.customColor,
      this.customTitleColor,
      this.customTitleSize});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Flexible(
          flex: customTitleSize ?? 4,
          child: SizedBox(
            width: double.infinity,
            child: Text(
              title,
              style: mainBody5.copyWith(
                  color: customTitleColor ?? Colors.black54,
                  fontWeight: FontWeight.w500),
            ),
          ),
        ),
        SizedBox(width: margin8),
        Flexible(
          flex: customTitleSize == null
              ? 6
              : (10 - int.parse(customTitleSize.toString())),
          child: SizedBox(
            width: double.infinity,
            child: dataCustom ??
                Text(
                  data,
                  style: mainBody5.copyWith(
                    color: customColor ?? Colors.black87,
                  ),
                ),
          ),
        ),
      ],
    );
  }
}
