import 'package:kernel_camp/data/entity/model/base_entity.dart';
import 'package:kernel_camp/data/entity/model/manager.dart';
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

  Future<CallResult<ManagerEntity>> getManager(String userId) {
    final uri = toApiUri(
      "api/dev/getManagers",
      params: {
        "user_id": userId,
      },
    );

    return safeGetApiCall<ManagerEntity>(
      uri: uri,
      jsonParser: managerEntityFromJson,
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

  Future<CallResult<TimeOffRequestListEntity>> getTimeOffRequestList({
    required String startDate,
    required String endDate,
    required List<String> statusList,
    String? employeeId,
  }) {
    var params = <String, String>{
      "start_date": startDate,
      "end_date": endDate,
      "employee": endDate,
      "status": statusList.join(","),
    };
    if (employeeId != null) {
      params["employee"] = employeeId;
    }
    final uri = toApiUri(
      "apiv2/timeoff_tracker/getTimeOffRequests",
      params: params,
    );

    return safeGetApiCall<TimeOffRequestListEntity>(
      uri: uri,
      jsonParser: timeOffRequestListEntityFromJson,
    );
  }

  Future<CallResult<BaseEntity>> approveDenyTimeOffRequest({
    required String? tlHodId,
    required String requestAction,
    required String requestId,
    required String details,
    required String requestedUserId,
  }) {
    final uri = toApiUri("apiv2/timeoff/approveDenyTimeOffRequest");
    final Map<String, dynamic> params = {
      "request_action": requestAction,
      "request_id": requestId,
      "details": details,
      "requsted_user_id": requestedUserId,
    };

    if (tlHodId != null) {
      params["tl_hod"] = tlHodId;
    }

    return safePostApiCall(
      uri: uri,
      params: params,
      jsonParser: baseEntityFromJson,
    );
  }
}
