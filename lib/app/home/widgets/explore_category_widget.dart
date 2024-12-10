import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:flutter/material.dart';

class ExploreCategoryWidget extends StatelessWidget {
  final bool isActive;
  final String title;
  final IconData icon;
  final Function onTap;
  const ExploreCategoryWidget(
      {super.key,
      required this.onTap,
      this.isActive = false,
      required this.title,
      required this.icon});

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: 0.8,
      child: AspectRatio(
        aspectRatio: 1,
        child: GestureDetector(
          onTap: () {
            onTap();
          },
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
                border: Border.all(
                    color:
                        isDarkTheme(context) ? Colors.white54 : Colors.black54),
                color: isActive
                    ? Theme.of(context).primaryColor
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(8)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  color: isActive
                      ? Colors.white
                      : isDarkTheme(context)
                          ? Colors.white54
                          : Colors.black54,
                ),
                SizedBox(
                  height: margin4,
                ),
                Text(
                  title,
                  style: isActive
                      ? mainBody5.copyWith(
                          fontWeight: FontWeight.bold, color: Colors.white)
                      : mainBodyFont(context,
                          type: FontBodyType.body5, textOpacity: 0.54),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
