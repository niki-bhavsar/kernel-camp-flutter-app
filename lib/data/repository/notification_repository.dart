import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/notification_services.dart';

abstract interface class NotificationRepository {
  Future<QuerySnapshot> getNotificationData();

  Future<bool> deleteNotificationList();
}

base class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationServices notificationServices;
  final SessionPref sessionPref;

  NotificationRepositoryImpl(this.notificationServices, this.sessionPref);

  @override
  Future<QuerySnapshot> getNotificationData() async {
    return await notificationServices.getNotifications();
  }

  @override
  Future<bool> deleteNotificationList() async {
    return await notificationServices.deleteUserNotifications();
  }
}
