import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:logging/logging.dart';

import 'crashlytics.dart';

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
    final data = message?.data ?? {};
    if (notification == null) return;

    final title = notification.title;
    final body = notification.body;

    String? userId = data['user_id'];
    String? action = data['action'] ?? "";

    showAlertDialog(context, title, body, userId, action);
  }

  void showAlertDialog(
    BuildContext context,
    String? title,
    String? body,
    String? userId,
    String? action,
  ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title ?? 'Notification'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(body ?? 'You have received a new notification.'),
            ],
          ),
          actions: [
            TextButton(
              child: Text(
                (action!.contains("BIRTHDAY") || action.contains("WORK_ANNIVERSARY"))
                    ? "View Profile"
                    : "OK",
              ),
              onPressed: () {
                Navigator.of(context).pop();
                if (action.contains("BIRTHDAY") || action.contains("WORK_ANNIVERSARY")) {
                  final sessionPref = GetIt.instance.get<SessionPref>();
                  if (userId != sessionPref.getUserId()) {
                    context.navigateAndPush2(AppRoute.profile, userId.toString());
                  }
                } else if (action.contains("TimeCard")) {
                  context.navigateAndPush(AppRoute.timeTracker);
                } else if (action.contains("TimeOff")) {
                  context.navigateAndPush(AppRoute.timeOffTracker);
                }
              },
            ),
            TextButton(
              child: const Text("Cancel"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            )
          ],
        );
      },
    );
  }

  Future<String?> getToken() async {
    final firebaseMessaging = FirebaseMessaging.instance;
    String? token;
    try {
      token = await firebaseMessaging.getToken(vapidKey: "BG458mWDdDfw8B1DO-KtdoOHQup8W-oeItaO0PRYK03y5V3L2cnNJKjYOr1s1bMa4I5b_eG5t4JEVgT3fpu_uMg");
    } catch (ex) {
      Logger.root.warning(ex.toString() ?? "Firebase messaging init failed");
      if (!kIsWeb) Crashlytics.instance.setFireBaseLog(ex.toString());
    }
    Logger.root.info('FCM Token : $token');
    return token;
  }
}
