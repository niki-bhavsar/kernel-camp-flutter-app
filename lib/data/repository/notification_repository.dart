import 'package:kernel_camp/data/entity/notification_card_list_entity.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/notification_services.dart';
import '../service/model/call_result.dart';

abstract interface class NotificationRepository {
  Future<CallResult<NotificationListEntity>> getNotificationData(
      String startDate, String endDate, String projectId);
}

base class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationServices notificationServices;
  final SessionPref sessionPref;

  NotificationRepositoryImpl(this.notificationServices, this.sessionPref);

  @override
  Future<CallResult<NotificationListEntity>> getNotificationData(
      String startDate, String endDate, String projectId) async {
    return await notificationServices.getNotificationData(
        startDate, endDate, projectId);
  }
}
