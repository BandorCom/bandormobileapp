import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final Function? onTap;
  final String title;
  const CustomButton({super.key, this.onTap, this.title = ''});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        if (onTap != null) {
          onTap!();
        }
      },
      style: ButtonStyle(shape: WidgetStateProperty.resolveWith<OutlinedBorder>(
        (states) {
          return RoundedRectangleBorder(borderRadius: BorderRadius.circular(8));
        },
      ), backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
        return Theme.of(context).primaryColor;
      })),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: margin24 / 2),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: mainBody4.copyWith(
                  color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
