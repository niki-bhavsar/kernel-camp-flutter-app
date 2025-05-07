import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/util/url_launcher_util.dart';
import 'package:share_plus/share_plus.dart';

class MessagingHandler {
  final BuildContext context;
  final String title;
  final String message;
  final Map<String, dynamic> data;

  MessagingHandler({
    required this.context,
    required this.title,
    required this.message,
    required this.data,
  });

  showOthersBirthdayAlert() {
    String? userId = data['user_id'];
    _showAlert(
      title,
      message,
      positiveAction: "Send Wishes",
      positiveClick: () {
        Navigator.of(context).pop();
        if (userId != null) _sendWishes(userId, isBirthday: true);
      },
      negativeAction: "Cancel",
      negativeClick: () {
        Navigator.of(context).pop();
      },
    );
  }

  showOthersWorkAnniversaryAlert() {
    String? userId = data['user_id'];
    _showAlert(
      title,
      message,
      positiveAction: "Send Wishes",
      positiveClick: () {
        Navigator.of(context).pop();
        if (userId != null) _sendWishes(userId, isBirthday: false);
      },
      negativeAction: "Cancel",
      negativeClick: () {
        Navigator.of(context).pop();
      },
    );
  }

  showAppUpdateAlert() {
    _showAlert(
      title,
      message,
      positiveAction: "Update",
      positiveClick: () {
        Navigator.of(context).pop();
        UrlLauncherUtil.openStoreUrl();
      },
      negativeAction: "Cancel",
      negativeClick: () {
        Navigator.of(context).pop();
      },
    );
  }

  showAlbumAlert() {
    String? albumLink = data['album_link'];
    _showAlert(
      title,
      message,
      positiveAction: "Go to Album",
      positiveClick: () {
        if (albumLink != null) UrlLauncherUtil.openUrl(albumLink);
      },
      negativeAction: "Cancel",
      negativeClick: () {
        Navigator.of(context).pop();
      },
    );
  }

  showGeneralAlert({
    String positiveAction = "Okay",
  }) {
    _showAlert(
      title,
      message,
      positiveAction: positiveAction,
      positiveClick: () {
        Navigator.of(context).pop();
      },
    );
  }

  _showAlert(
    String title,
    String body, {
    String positiveAction = "Okay",
    VoidCallback? positiveClick,
    String? negativeAction,
    VoidCallback? negativeClick,
  }) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          content: Text(
            body,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          actions: <Widget>[
            if (negativeAction != null)
              TextButton(
                style: TextButton.styleFrom(
                  textStyle: Theme.of(context)
                      .textTheme
                      .labelMedium
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
                child: Text(negativeAction.toUpperCase()),
                onPressed: () {
                  negativeClick?.call();
                },
              ),
            TextButton(
              style: TextButton.styleFrom(
                textStyle:
                    Theme.of(context).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              child: Text(
                positiveAction.toUpperCase(),
              ),
              onPressed: () {
                positiveClick?.call();
              },
            ),
          ],
        );
      },
    );
  }

  _sendWishes(String userId, {bool isBirthday = true}) async {
    final result = await GetIt.instance.get<ContactRepository>().getContactById(userId);
    if (result is Success<Contact>) {
      var message = MessagingHandler.getMessage(
        result.data,
        isBirthday: isBirthday,
      );
      SharePlus.instance.share(ShareParams(text: message));
    }
  }

  static String getMessage(Contact contact, {bool isBirthday = true}) {
    // Signature will be of logged in user
    final sessionPref = GetIt.instance.get<SessionPref>();
    String signature = "${sessionPref.getUserName()} | ${sessionPref.getUserDepartment()} Team";

    String message = "Hi ${contact.firstName}, ";
    if (isBirthday) {
      message +=
          "Wish you many many happy returns of the day! \uD83C\uDF89\uD83C\uDF82\n\n- $signature";
    } else {
      final year = DateTime.now().year - (contact.hireDate?.year ?? 0);
      final ordinal = _getNumberOrdinal(year);
      message += "Congratulations on your $ordinal work anniversary!! \uD83C\uDF89\n\n- $signature";
    }
    return message;
  }

  static String _getNumberOrdinal(int number) {
    final suffixes = ["th", "st", "nd", "rd", "th", "th", "th", "th", "th", "th"];
    final index = number % 10;
    if (index >= 11 && index <= 12) {
      return "${number}th";
    } else {
      return number.toString() + suffixes[number % 10];
    }
  }
}
