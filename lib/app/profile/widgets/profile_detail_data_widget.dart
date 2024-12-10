import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:flutter/material.dart';

class ProfileDetailDataWidget extends StatelessWidget {
  final String title;
  final String? data;
  final bool isLastData;
  final Widget? customData;
  const ProfileDetailDataWidget(
      {super.key,
      this.title = '',
      this.data = '',
      this.isLastData = false,
      this.customData});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: margin24 / 2),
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
          Flexible(
            flex: 3,
            child: SizedBox(
              width: double.infinity,
              child: Text(
                title,
                style: mainBodyFont(context,
                    type: FontBodyType.body5, textOpacity: 0.54),
              ),
            ),
          ),
          SizedBox(
            width: margin4,
          ),
          Flexible(
              flex: 7,
              child: SizedBox(
                width: double.infinity,
                child: customData ??
                    Text(
                      data ?? Languages.of(context).dataNotSetYet,
                      style: mainBodyFont(context,
                              type: FontBodyType.body5,
                              textOpacity: data == null ? 0.54 : 1)
                          .copyWith(
                        fontStyle:
                            data == null ? FontStyle.italic : FontStyle.normal,
                      ),
                    ),
              ))
        ],
      ),
    );
  }
}
