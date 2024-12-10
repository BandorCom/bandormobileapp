import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:flutter/material.dart';

class TitleWithWidget extends StatelessWidget {
  final double? customTitleSize;
  final double? customMargin;
  final bool? withHelp;
  final String? validation;
  final Color? customColorTitle;
  final Widget? crossTitleWidget;
  final bool isRequired;
  final String title;
  final Widget child;

  const TitleWithWidget(
      {super.key,
      this.customTitleSize,
      this.customMargin,
      this.withHelp = false,
      this.validation,
      this.customColorTitle,
      this.crossTitleWidget,
      this.isRequired = false,
      this.title = '',
      required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        title.isEmpty
            ? const SizedBox()
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Row(
                          children: [
                            Text(
                              title,
                              style: mainBodyFont(context,
                                      type: FontBodyType.body4)
                                  .copyWith(
                                fontSize: customTitleSize ?? 13,
                              ),
                            ),
                          ],
                        ),
                        isRequired
                            ? Text(
                                ' *',
                                style: mainFont.copyWith(
                                  color: Colors.red,
                                  fontSize: customTitleSize ?? 13,
                                ),
                              )
                            : Container()
                      ],
                    ),
                  ),
                  crossTitleWidget ?? Container()
                ],
              ),
        title.isEmpty
            ? const SizedBox()
            : SizedBox(height: customMargin ?? margin8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            child,
            validation == null
                ? Container()
                : Container(
                    margin: EdgeInsets.only(top: margin4),
                    child: Text(
                      validation!,
                      style: mainBody5.copyWith(color: Colors.red),
                    ),
                  )
          ],
        )
      ],
    );
  }
}
