import 'package:kernel_camp/data/entity/model/notification.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/notification_services.dart';

abstract interface class NotificationRepository {
  Future<List<Notification>> getNotifications();

  Future deleteNotificationList();
}

base class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationServices notificationServices;
  final SessionPref sessionPref;

  NotificationRepositoryImpl({
    required this.sessionPref,
    required this.notificationServices,
  });

  @override
  Future<List<Notification>> getNotifications() {
    return notificationServices.getNotifications(sessionPref.getUserId());
  }

  @override
  Future deleteNotificationList() {
    return notificationServices.deleteUserNotifications(sessionPref.getUserId());
  }
}
