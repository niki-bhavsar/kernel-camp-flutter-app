import 'package:kernel_camp/data/entity/time_off_request_list_entity.dart';
import 'package:kernel_camp/data/entity/time_off_tracker_entity.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

import '../entity/time_off_list_entity.dart';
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
    String userId,
    String startDate,
    String endDate,
    int hours,
    bool isFullDay,
    String selectedTLHOd,
    String details,
    String leaveType,
    String? filePath,
  ) {
    final uri = toApiUri("apiv2/timeoff/addTimeOff");
    final Map<String, dynamic> params = {
      "start_date": startDate,
      "end_date": endDate,
      "hours": hours,
      "full_day": isFullDay,
      "details": details,
      "user_id": userId,
      "leave_type": leaveType,
    };

    if (selectedTLHOd.isNotEmpty) {
      params["tl_hod"] = selectedTLHOd;
    } else {
      params["fa_entry"] = 1;
    }

    final Map<String, String> files = {};
    if (filePath != null && filePath.isNotEmpty) {
      files["document_file"] = filePath;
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
