import 'dart:io';

import 'package:bandar_motor/app/product/cubits/sparepart_cubit.dart';
import 'package:bandar_motor/app/product/sparepart_service.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/functions/show_snackbar.dart';
import 'package:bandar_motor/shared/functions/yes_or_no_dialog.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/photo_source_picker_widget.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:stacked/stacked.dart';

class MySparepartDetailVM extends BaseViewModel {
  SparepartCubit sparepartCubit = SparepartCubit();

  onDeleteImage(BuildContext context, {required String id}) async {
    yesOrNoDialog(context,
            title: Languages.of(context).deletePhoto,
            desc: Languages.of(context).deletePhotoDesc)
        .then((value) {
      if (value) {
        SparepartService.deleteImage(context, id: id).then((valueAPI) {
          if (valueAPI.status == RequestStatus.successRequest) {
            Navigator.pop(context, true);
            showSnackbar(context,
                title: Languages.of(context).deletePhoto,
                message: Languages.of(context).deletePhotoSuccess,
                customColor: Colors.green);
          } else {
            showSnackbar(context,
                title: Languages.of(context).deletePhoto,
                message: Languages.of(context).deletePhotoFailed,
                customColor: Colors.orange);
          }
        });
      }
    });
  }

  onAddProductImage(BuildContext context, {required String id}) async {
    bool? resultPick = await showModalBottomSheet(
        context: context,
        backgroundColor: isDarkTheme(context) ? Colors.black : Colors.white,
        constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height * 0.4,
            maxHeight: MediaQuery.of(context).size.height * 0.4),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20), topRight: Radius.circular(20)),
        ),
        builder: (context) {
          return const PhotoPickerSource();
        });
    if (resultPick != null) {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
          source: resultPick ? ImageSource.camera : ImageSource.gallery);

      if (image != null && context.mounted) {
        SparepartService.addSparepartImage(context,
                id: id, image: File(image.path))
            .then((value) {
          if (value.status == RequestStatus.successRequest) {
            sparepartCubit.onLoadDetailSparepart(context, id: id);
            showSnackbar(context,
                title: Languages.of(context).addPhoto,
                message: Languages.of(context).addPhotoSuccess,
                customColor: Colors.green);
          } else {
            showSnackbar(context,
                title: Languages.of(context).addPhoto,
                message: Languages.of(context).addPhotoFailed,
                customColor: Colors.orange);
          }
        });
      }
    }
  }

  onDeleteProduct(BuildContext context, {required String id}) {
    yesOrNoDialog(context,
            title: Languages.of(context).deleteProduct,
            desc: Languages.of(context).deleteProductDesc)
        .then((value) {
      if (value) {
        SparepartService.deleteSparepart(context, id: id).then((valueAPI) {
          if (valueAPI.status == RequestStatus.successRequest) {
            Navigator.pop(context, true);
            showSnackbar(context,
                title: Languages.of(context).deleteProduct,
                message: Languages.of(context).deleteProductSuccess,
                customColor: Colors.green);
          } else {
            showSnackbar(context,
                title: Languages.of(context).deleteProduct,
                message: Languages.of(context).deleteProductFailed,
                customColor: Colors.orange);
          }
        });
      }
    });
  }
}
