import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kernel_camp/extension/platform_extension.dart';

class ImagePickerOptionDialog {
  final String option1Title;
  final IconData option1Icon;
  final String option2Title;
  final IconData option2Icon;

  ImagePickerOptionDialog({
    required this.option1Title,
    required this.option1Icon,
    required this.option2Title,
    required this.option2Icon,
  });

  Future<ImageSource?> show(BuildContext context) async {
    return showDialog<ImageSource?>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          contentPadding: const EdgeInsets.all(24),
          title: Text(
            'Choose Option'.tr(),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 16),
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Expanded(
                    flex: 1,
                    child: InkWell(
                      onTap: () {
                        Navigator.of(context).pop(ImageSource.camera);
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(1.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              option1Icon,
                              size: 24,
                              color: Colors.grey[800]!,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              option1Title,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    flex: 1,
                    child: InkWell(
                      onTap: () {
                        Navigator.of(context).pop(ImageSource.gallery);
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(1.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              option2Icon,
                              size: 24,
                              color: Colors.grey[800]!,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              option2Title,
                              style: Theme.of(context).textTheme.bodyMedium,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('action_cancel'.tr()),
            ),
          ],
        );
      },
    );
  }

  static Future<ImageSource?> showImagePicker(BuildContext context) async {
    if (context.isWeb || context.isDesktop) {
      return ImageSource.gallery;
    }
    return ImagePickerOptionDialog(
      option1Title: 'Capture',
      option1Icon: Icons.camera_alt_outlined,
      option2Title: 'Gallery',
      option2Icon: Icons.photo_outlined,
    ).show(context);
  }
}
