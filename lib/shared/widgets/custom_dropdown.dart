import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:flutter/material.dart';

class CustomDropdown extends StatelessWidget {
  final String? data;
  final String hintText;
  final Function? onTap;
  final Color? customColor;
  final IconData? customIcon;
  const CustomDropdown(
      {super.key,
      this.data,
      this.hintText = '',
      this.onTap,
      this.customColor,
      this.customIcon});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onTap != null) {
          onTap!();
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(
            vertical: margin24 / 2, horizontal: margin24 / 2),
        decoration: BoxDecoration(
            border: Border.all(color: Colors.black12),
            color: customColor ?? basicBackgroundColor,
            borderRadius: BorderRadius.circular(6)),
        child: Row(
          children: [
            Expanded(
              child: Text(
                data ?? hintText,
                style: mainBody4.copyWith(
                    color: data == null ? Colors.black54 : Colors.black87),
              ),
            ),
            SizedBox(
              width: margin16,
            ),
            Icon(
              customIcon ?? Icons.keyboard_arrow_down_rounded,
              color: Colors.black54,
            )
          ],
        ),
      ),
    );
  }
}
