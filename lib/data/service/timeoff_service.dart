import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/env.dart';
import 'package:kernel_camp/data/entity/time_off_tracker_entity.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import '../entity/time_off_list_entity.dart';
import '../preference/session_pref.dart';
import 'base_service.dart';

class TimeOffService extends BaseService {
  Future<CallResult<TimeOffListEntity>> getTimeOffList() {
    int currentYear = DateTime.now().year;
    final uri = Uri.parse(
        "${Environment.baseUrl}?route=apiv2/timeoff_tracker/getTimeOffs&year=$currentYear");

    return safeGetApiCall<TimeOffListEntity>(
        uri: uri, jsonParser: timeOffListEntityFromJson, requiredLogin: true);
  }

  Future<CallResult<TimeOffTrackerEntity>> addTimeOff(
      String startDate,
      String endDate,
      int hours,
      bool isFullDay,
      int selectedTLHOd,
      String details,
      String leaveType,
      String documentFile) async {
    final uri =
        Uri.parse("${Environment.baseUrl}?route=apiv2/timeoff/addTimeOff");
    final sessionPref = GetIt.instance.get<SessionPref>();
    final Map<String, dynamic> params = {};
    params["start_date"] = startDate;
    params["end_date"] = endDate;
    params["hours"] = hours;
    params["full_day"] = isFullDay;
    params["tl_hod"] = selectedTLHOd;
    params["details"] = details;
    params["user_id"] = int.parse(sessionPref.getUserId());
    params["leave_type"] = leaveType;
    final Map<String, String> files = {};
    files["document_file"] = documentFile;
    return safeMultipartApiCall(
        uri: uri,
        params: params,
        files: files,
        jsonParser: timeOffTrackerEntityFromJson,
        requiredLogin: true);
  }
}
