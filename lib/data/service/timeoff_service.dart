import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/entity/time_off_request_list_entity.dart';
import 'package:kernel_camp/data/entity/time_off_tracker_entity.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

import '../entity/time_off_list_entity.dart';
import '../preference/session_pref.dart';
import 'base_service.dart';

class TimeOffService extends BaseService {
  Future<CallResult<TimeOffListEntity>> getTimeOffList() {
    final currentYear = DateTime.now().year.toString();

    final uri = toApiUri(
      "apiv2/timeoff_tracker/getTimeOffs",
      params: {
        "year": currentYear,
      },
    );

    return safeGetApiCall<TimeOffListEntity>(
      uri: uri,
      jsonParser: timeOffListEntityFromJson,
    );
  }

  Future<CallResult<TimeOffTrackerEntity>> addTimeOff(
    String startDate,
    String endDate,
    int hours,
    bool isFullDay,
    int selectedTLHOd,
    String details,
    String leaveType,
    String? documentFile,
  ) {
    final uri = toApiUri("apiv2/timeoffrequest/addTimeOff");

    final sessionPref = GetIt.instance.get<SessionPref>();
    final Map<String, dynamic> params = {
      "start_date": startDate,
      "end_date": endDate,
      "hours": hours,
      "full_day": isFullDay,
      "tl_hod": selectedTLHOd,
      "details": details,
      "user_id": int.parse(sessionPref.getUserId()),
      "leave_type": leaveType,
    };

    final Map<String, String> files = {};
    if (documentFile != null && documentFile.isNotEmpty) {
      files["document_file"] = documentFile;
    }

    return safeMultipartApiCall(
      uri: uri,
      params: params,
      files: files,
      jsonParser: timeOffTrackerEntityFromJson,
    );
  }

  Future<CallResult<TimeOffRequestListEntity>> getTimeOffRequestList() {
    final currentYear = DateTime.now().year.toString();
    final uri = toApiUri(
      "apiv2/timeoff_tracker/getTimeOffRequests",
      params: {
        "start_date": "$currentYear-01-01",
        "end_date": "$currentYear-12-31",
        "status": "Approved,Pending,Cancelled,Denied",
      },
    );

    return safeGetApiCall<TimeOffRequestListEntity>(
      uri: uri,
      jsonParser: timeOffRequestListEntityFromJson,
    );
  }
}
