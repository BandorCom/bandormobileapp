import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:flutter/material.dart';

String getCategoryLocalization(BuildContext context, String id) {
  if (id == '9b285c4b-4c61-41af-b4bb-762eb893129f') {
    return Languages.of(context).bikeLabel;
  } else if (id == '9b58fbd7-2725-42ac-8e52-dd1f7f2a7fd1') {
    return Languages.of(context).sparepartLabel;
  } else if (id == '9d83ee33-bc2a-4643-81ec-f4e9de6a2905') {
    return Languages.of(context).apparel;
  }

  return '';
}
