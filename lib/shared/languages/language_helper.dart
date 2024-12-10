import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:flutter/material.dart';

isEnglish(BuildContext context) {
  return Languages.of(context).save.toLowerCase() == 'save';
}
