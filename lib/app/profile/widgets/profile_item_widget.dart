import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:flutter/material.dart';

class ProfileItemWidget extends StatelessWidget {
  final String title;
  final IconData icons;
  final bool isLastData;
  final Function onTap;
  const ProfileItemWidget(
      {super.key,
      this.title = '',
      required this.icons,
      required this.onTap,
      this.isLastData = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap();
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: margin16),
        decoration: BoxDecoration(
            border: Border(
                bottom: BorderSide(
                    color: isLastData
                        ? Colors.transparent
                        : isDarkTheme(context)
                            ? Colors.white12
                            : Colors.black12))),
        child: Row(
          children: [
            Icon(
              icons,
              color: isDarkTheme(context) ? Colors.white54 : Colors.black54,
            ),
            SizedBox(
              width: margin8,
            ),
            Expanded(
                child: Text(
              title,
              style: mainBodyFont(context, type: FontBodyType.body5),
            )),
            SizedBox(
              width: margin8,
            ),
            Icon(Icons.arrow_forward_ios_rounded,
                color: isDarkTheme(context) ? Colors.white54 : Colors.black54,
                size: 16)
          ],
        ),
      ),
    );
  }
}
