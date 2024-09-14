import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:logging/logging.dart';

import 'crashlytics.dart';
import 'firebase_constant.dart';
import 'messaging/messaging_handler.dart';

Messaging messaging = Messaging();

class Messaging {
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
      case "BIRTHDAY_NOTIFICATION_SELF":
        handler.showSelfBirthdayAlert();
        return;
      case "BIRTHDAY_NOTIFICATION_OTHERS":
        handler.showOthersBirthdayAlert();
        return;
      case "WORK_ANNIVERSARY_NOTIFICATION_SELF":
        handler.showSelfWorkAnniversaryAlert();
        return;
      case "WORK_ANNIVERSARY_NOTIFICATION_OTHERS":
        handler.showOthersWorkAnniversaryAlert();
        return;
      case "LEAVE_NOTIFICATION":
        handler.showLeaveAlert();
        return;
      case "HOLIDAY_NOTIFICATION":
        handler.showHolidayAlert();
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
