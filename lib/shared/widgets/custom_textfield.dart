import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextfield extends StatelessWidget {
  final TextEditingController? controller;
  final bool? enabled;
  final Function(String)? onChanged;
  final int? maxLength;
  final int? maxLines;
  final TextInputType? keyboardType;
  final bool? obscureText;
  final List<TextInputFormatter>? inputFormatters;
  final String? hintText;
  final double? customRadius;
  final Color? customColorFill;
  final EdgeInsetsGeometry? contentPadding;
  final Widget? prefixWidget;
  final Widget? suffixWidget;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;

  const CustomTextfield(
      {super.key,
      this.enabledBorder,
      this.focusedBorder,
      this.controller,
      this.enabled,
      this.onChanged,
      this.maxLength,
      this.maxLines,
      this.keyboardType,
      this.obscureText,
      this.inputFormatters,
      this.hintText,
      this.customRadius,
      this.customColorFill,
      this.contentPadding,
      this.prefixWidget,
      this.suffixWidget});

  @override
  Widget build(BuildContext context) {
    return TextField(
        controller: controller,
        enabled: enabled ?? true,
        onChanged: onChanged,
        maxLength: maxLength,
        cursorColor: Theme.of(context).primaryColor,
        maxLines: maxLines ?? 1,
        keyboardType: keyboardType ?? TextInputType.text,
        obscureText: obscureText ?? false,
        inputFormatters: inputFormatters,
        buildCounter: (context,
            {required currentLength, required isFocused, required maxLength}) {
          return const SizedBox();
        },
        style: mainBody4,
        decoration: InputDecoration(
            floatingLabelStyle:
                mainBody4.copyWith(color: Theme.of(context).primaryColor),
            labelStyle: mainBody4,
            enabledBorder: enabledBorder ??
                OutlineInputBorder(
                  borderSide:
                      const BorderSide(color: Colors.black12, width: 1.2),
                  borderRadius: BorderRadius.circular(6),
                ),
            hintText: hintText,
            focusedBorder: focusedBorder ??
                OutlineInputBorder(
                  borderSide: BorderSide(
                      color: Theme.of(context).primaryColor, width: 1.5),
                  borderRadius: BorderRadius.circular(customRadius ?? 6),
                ),
            fillColor: customColorFill ?? Colors.white,
            filled: true,
            contentPadding: contentPadding ??
                EdgeInsets.symmetric(
                    vertical: margin24 / 2, horizontal: margin24 / 2),
            errorMaxLines: 10,
            hintStyle: mainBody4,
            prefixIcon: prefixWidget,
            suffixIcon: suffixWidget,
            suffixIconColor: Colors.grey,
            border: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.black12),
              borderRadius: BorderRadius.circular(
                customRadius ?? 6,
              ),
            )));
  }
}
