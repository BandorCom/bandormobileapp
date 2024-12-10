import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:flutter/material.dart';

class BottomNavigationItemWidget extends StatelessWidget {
  final int activeIndex;
  final int index;
  final Function(int) onTap;
  final String title;
  final String titleIcon;
  const BottomNavigationItemWidget(
      {super.key,
      required this.titleIcon,
      required this.activeIndex,
      required this.index,
      required this.onTap,
      this.title = ''});

  @override
  Widget build(BuildContext context) {
    return Flexible(
      flex: 1,
      child: GestureDetector(
        onTap: () {
          onTap(index);
        },
        child: Stack(
          children: [
            SizedBox(
              width: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                      width: 24,
                      height: 24,
                      child: ImageIcon(
                        AssetImage(
                          'assets/$titleIcon',
                        ),
                        color: activeIndex == index
                            ? Theme.of(context).primaryColor
                            : isDarkTheme(context)
                                ? Colors.white54
                                : Colors.black54,
                      )),
                  const SizedBox(
                    height: 2,
                  ),
                  Text(
                    title,
                    style: mainBody5.copyWith(
                        color: activeIndex == index
                            ? Theme.of(context).primaryColor
                            : isDarkTheme(context)
                                ? Colors.white54
                                : Colors.black54),
                  )
                ],
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: FractionallySizedBox(
                widthFactor: 0.7,
                child: Container(
                  width: double.infinity,
                  height: 4,
                  decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(8),
                      ),
                      color: activeIndex == index
                          ? Theme.of(context).primaryColor
                          : Colors.transparent),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
