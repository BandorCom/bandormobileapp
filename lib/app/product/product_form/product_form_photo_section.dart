import 'package:bandar_motor/app/product/product_form_vm.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class ProductFormPhotoSection extends StatelessWidget {
  final ProductFormVM model;
  const ProductFormPhotoSection({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: Wrap(
            spacing: margin24 / 2,
            runSpacing: margin24 / 2,
            children: [
              for (var i in model.selectedImage)
                FractionallySizedBox(
                  widthFactor: 0.30,
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Stack(
                      children: [
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            width: double.infinity,
                            height: double.infinity,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                image: DecorationImage(
                                    image: FileImage(i), fit: BoxFit.cover)),
                          ),
                        ),
                        Positioned(
                          top: margin4,
                          right: margin4,
                          child: GestureDetector(
                            onTap: () {
                              model.onRemoveImage(i);
                            },
                            child: Container(
                              width: 20,
                              height: 20,
                              decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.black54),
                              alignment: Alignment.center,
                              child: const Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 14,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              model.selectedImage.length < 10
                  ? FractionallySizedBox(
                      widthFactor: 0.30,
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: GestureDetector(
                          onTap: () {
                            model.onPickImage(context);
                          },
                          child: Container(
                            width: double.infinity,
                            height: double.infinity,
                            decoration: BoxDecoration(
                                color: Colors.transparent,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                    color: Theme.of(context).primaryColor)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.camera_alt_rounded,
                                  color: Theme.of(context).primaryColor,
                                ),
                                SizedBox(
                                  height: margin4,
                                ),
                                Text(
                                  Languages.of(context).addPhoto,
                                  style: mainBody5.copyWith(
                                      color: Theme.of(context).primaryColor),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    )
                  : Container()
            ],
          ),
        ),
        SizedBox(
          height: margin16,
        ),
        Container(
          alignment: Alignment.centerLeft,
          child: Text(
            Languages.of(context).max10Photos,
            style: mainBodyFont(context,
                    type: FontBodyType.body5, textOpacity: 0.54)
                .copyWith(fontStyle: FontStyle.italic),
          ),
        ),
        SizedBox(
          height: margin32,
        ),
        CustomButton(
          onTap: () {
            model.onConfirmPhoto(context);
          },
          title: Languages.of(context).next,
        ),
        SizedBox(
          height: margin32,
        ),
      ],
    );
  }
}
