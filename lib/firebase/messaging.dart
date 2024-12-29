import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:logging/logging.dart';

import 'crashlytics.dart';
import 'firebase_constant.dart';
import 'messaging/messaging_handler.dart';

Messaging messaging = Messaging();

class Messaging {
  static const birthdayNotificationSelf = 'BIRTHDAY_NOTIFICATION_SELF';
  static const birthdayNotificationOther = 'BIRTHDAY_NOTIFICATION_OTHERS';
  static const workAnniversaryNotificationSelf = 'WORK_ANNIVERSARY_NOTIFICATION_SELF';
  static const workAnniversaryNotificationOthers = 'WORK_ANNIVERSARY_NOTIFICATION_OTHERS';
  static const leaveNotification = 'LEAVE_NOTIFICATION';
  static const holidayNotification = 'HOLIDAY_NOTIFICATION';
  static const albumAnniversaryNotification = 'ALBUM_ANNIVERSARY_NOTIFICATION';
  static const newAlbumNotification = 'NEW_ALBUM_NOTIFICATION';
  static const appUpdateNotification = 'APP_UPDATE_NOTIFICATION';
  static const missingTimeCardNotification = 'MISSING_TIME_CARD_NOTIFICATION';
  static const timeOffRequestNotification = 'TIME_OFF_REQUEST_NOTIFICATION';
  static const timeOffApproveNotification = 'TIME_OFF_APPROVE_NOTIFICATION';
  static const timeOffCancelNotification = 'TIME_OFF_CANCEL_NOTIFICATION';
  static const timeOffDeclineNotification = 'TIME_OFF_DECLINE_NOTIFICATION';

  setup() async {
    // FirebaseMessaging.onMessage.listen(_handleMessage);
    // FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
    // FirebaseMessaging.instance.getInitialMessage().then(_handleMessage);
    final firebaseMessaging = FirebaseMessaging.instance;

    // iOS Configuration, Enabling foreground notifications
    firebaseMessaging.setForegroundNotificationPresentationOptions(
      badge: true,
      alert: true,
      sound: true,
    );

    await firebaseMessaging.requestPermission(
      alert: true,
      announcement: true,
      badge: true,
      sound: true,
      criticalAlert: true,
    );

    getToken();
  }

  onMessage(BuildContext context, RemoteMessage? message) {
    final notification = message?.notification;
    final title = notification?.title;
    final body = notification?.body;
    if (notification == null || title == null || body == null) return;

    final data = message?.data ?? {};
    final handler = MessagingHandler(
      context: context,
      title: title,
      message: body,
      data: data,
    );

    switch (data['action']) {
      case birthdayNotificationOther:
        handler.showOthersBirthdayAlert();
        return;
      case workAnniversaryNotificationOthers:
        handler.showOthersWorkAnniversaryAlert();
        return;
      case birthdayNotificationSelf:
      case workAnniversaryNotificationSelf:
        handler.showGeneralAlert(positiveAction: "Thank You");
        return;
      case appUpdateNotification:
        handler.showAppUpdateAlert();
        return;
      case newAlbumNotification:
      case albumAnniversaryNotification:
        handler.showAlbumAlert();
        return;
      default:
        handler.showGeneralAlert();
        return;
    }
  }

  Future<String?> getToken() async {
    final firebaseMessaging = FirebaseMessaging.instance;
    String? token;
    try {
      token = await firebaseMessaging.getToken(
        vapidKey: FirebaseConstant.webVapidKey,
      );
    } catch (ex) {
      Logger.root.warning(ex.toString());
      if (!kIsWeb) Crashlytics.instance.setFireBaseLog(ex.toString());
    }
    Logger.root.info('FCM Token : $token');
    return token;
  }
}
