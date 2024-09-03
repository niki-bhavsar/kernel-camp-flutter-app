import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/env.dart';
import 'package:kernel_camp/data/entity/notification_card_list_entity.dart';
import '../preference/session_pref.dart';
import 'base_service.dart';
import 'model/call_result.dart';

class NotificationServices extends BaseService {
  Future<CallResult<NotificationListEntity>> getNotificationData(
      String startDate, String endDate, String projectId) async {
    final uri =
        Uri.parse("${Environment.baseUrl}?route=api/dev/getTimeCardData");
    final Map<String, String> params = {};

    final sessionPref = GetIt.instance.get<SessionPref>();

    params["user_id"] = sessionPref.getUserId();
    params["start_date"] = startDate;
    params["end_date"] = endDate;
    params["project_id"] = projectId;

    return safePostApiCall(
        uri: uri,
        params: params,
        jsonParser: notificationListEntityFromJson,
        requiredLogin: true);
  }
}
