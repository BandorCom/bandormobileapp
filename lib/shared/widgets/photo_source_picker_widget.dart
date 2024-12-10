import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class PhotoPickerSource extends StatelessWidget {
  final String? title;
  const PhotoPickerSource({super.key, this.title});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(vertical: margin16),
            child: Text(
              title ?? Languages.of(context).changeProfilePicture,
              style: mainBodyFont(context, type: FontBodyType.body2)
                  .copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
              child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                  width: MediaQuery.of(context).size.width * 0.8,
                  child: CustomButton(
                    title: Languages.of(context).takePhoto,
                    onTap: () {
                      Navigator.pop(context, true);
                    },
                  )),
              SizedBox(height: margin8),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.8,
                child: GestureDetector(
                  onTap: () {
                    Navigator.pop(context, false);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: margin24 / 2),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border:
                            Border.all(color: Theme.of(context).primaryColor)),
                    alignment: Alignment.center,
                    child: Text(
                      Languages.of(context).pickFromGallery,
                      style: mainBody4.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor),
                    ),
                  ),
                ),
              ),
            ],
          )),
          Container(
              margin: EdgeInsets.symmetric(vertical: margin16),
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Text(
                  Languages.of(context).cancel,
                  style:
                      mainBody4.copyWith(color: Theme.of(context).primaryColor),
                ),
              )),
        ],
      ),
    );
  }
}
