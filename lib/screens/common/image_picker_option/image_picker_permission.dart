import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kernel_camp/app/app_constant.dart';
import 'package:kernel_camp/extension/build_context_extension.dart';
import 'package:kernel_camp/theme/colors.dart';
import 'package:kernel_camp/widget/app_dialog.dart';
import 'package:permission_handler/permission_handler.dart';

Future<String?> getImage(BuildContext context, ImageSource imageSource) async {
  bool isPermissionGranted = await checkImagePickerPermission(context);
  if (!isPermissionGranted) {
    return null;
  }

  final image = await ImagePicker().pickImage(
    source: imageSource,
    maxHeight: 1024,
    maxWidth: 1024,
  );

  String? filePath = image?.path;
  if (filePath == null) return null;

  String ext = filePath.split(".").last.toLowerCase();
  if (!AppConstant.supportedImageFormats.contains(ext.toLowerCase())) {
    if (context.mounted) {
      context.showSnackBar('imagePicker_imageFormat_notSupportedError'.tr());
    }
    return null;
  }

  return _cropImage(filePath);
}

// Function to crop the selected image
Future<String?> _cropImage(String filePath) async {
  final croppedFile = await ImageCropper().cropImage(
    sourcePath: filePath,
    aspectRatio: const CropAspectRatio(ratioX: 1.0, ratioY: 1.0),
    uiSettings: [
      AndroidUiSettings(
        toolbarTitle: 'Crop Image',
        toolbarColor: lightColorScheme.primary,
        toolbarWidgetColor: Colors.white,
        initAspectRatio: CropAspectRatioPreset.original,
        lockAspectRatio: false,
      ),
      IOSUiSettings(
        minimumAspectRatio: 1.0,
        title: 'Crop Image',
      )
    ],
  );
  // if (croppedFile != null) {
  return croppedFile?.path;
  // }
}

Future<bool> checkImagePickerPermission(
  BuildContext context,
) async {
  if (Platform.isIOS) {
    // check camera permission
    const cameraPermission = Permission.camera;
    if (await cameraPermission.isDenied) {
      final result = await cameraPermission.request();
      if (result.isDenied || result.isPermanentlyDenied) {
        if (context.mounted) {
          _showMissingPermissionDialog(context, true);
        }
        return false;
      }
    } else if (await cameraPermission.isPermanentlyDenied) {
      if (context.mounted) {
        _showMissingPermissionDialog(context, true);
      }
      return false;
    }

    // check photos permission
    const photoPermission = Permission.photos;
    if (await photoPermission.isDenied) {
      final result = await photoPermission.request();
      if (result.isDenied || result.isPermanentlyDenied) {
        if (context.mounted) {
          _showMissingPermissionDialog(context, false);
        }
        return false;
      }
    } else if (await photoPermission.isPermanentlyDenied) {
      if (context.mounted) {
        _showMissingPermissionDialog(context, false);
      }
      return false;
    }
  }

  return true;
}

_showMissingPermissionDialog(BuildContext context, bool isCamera) {
  AppDialog(
    title: isCamera
        ? 'imagePicker_cameraPermissionDenied_title'.tr()
        : 'imagePicker_photoPermissionDenied_title'.tr(),
    message: isCamera
        ? 'imagePicker_captureImagePermissionDenied_message'.tr()
        : 'imagePicker_pickImagePermissionDenied_message'.tr(),
    positiveText: 'action_open_settings'.tr(),
    negativeText: 'action_cancel'.tr(),
    onPositiveClick: () {
      openAppSettings();
    },
  ).show(context);
}
