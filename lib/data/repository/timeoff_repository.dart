import 'package:kernel_camp/data/entity/model/base_entity.dart';
import 'package:kernel_camp/data/entity/model/manager.dart';
import 'package:kernel_camp/data/entity/time_off_list_entity.dart';
import 'package:kernel_camp/data/entity/time_off_request_list_entity.dart';
import 'package:kernel_camp/data/entity/time_off_tracker_entity.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/data/service/timeoff_service.dart';

abstract interface class TimeOffRepository {
  Future<CallResult<TimeOffListEntity>> getTimeOffList();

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
  );

  Future<CallResult<ManagerEntity>> getManager(String userId);

  Future<CallResult<BaseEntity>> approveDenyTimeOffRequest({
    required String? tlHodId,
    required String requestAction,
    required String requestId,
    required String details,
    required String requestedUserId,
  });

  Future<CallResult<TimeOffRequestListEntity>> getTimeOffRequestList({
    required String startDate,
    required String endDate,
    required List<String> statusList,
    String? employeeId,
  });
}

base class TimeOffRepositoryImpl implements TimeOffRepository {
  final TimeOffService timeOffService;
  final SessionPref sessionPref;

  TimeOffRepositoryImpl({
    required this.sessionPref,
    required this.timeOffService,
  });

  @override
  Future<CallResult<TimeOffListEntity>> getTimeOffList() async {
    return await timeOffService.getTimeOffList();
  }

  @override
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
    return timeOffService.addTimeOff(
      userId,
      startDate,
      endDate,
      hours,
      isFullDay,
      selectedTLHOd,
      details,
      leaveType,
      filePath,
    );
  }

  @override
  Future<CallResult<TimeOffRequestListEntity>> getTimeOffRequestList({
    required String startDate,
    required String endDate,
    required List<String> statusList,
    String? employeeId,
  }) async {
    return await timeOffService.getTimeOffRequestList(
      startDate: startDate,
      endDate: endDate,
      statusList: statusList,
      employeeId: employeeId,
    );
  }

  @override
  Future<CallResult<ManagerEntity>> getManager(String userId) {
    return timeOffService.getManager(sessionPref.getUserId());
  }

  @override
  Future<CallResult<BaseEntity>> approveDenyTimeOffRequest({
    required String? tlHodId,
    required String requestAction,
    required String requestId,
    required String details,
    required String requestedUserId,
  }) {
    return timeOffService.approveDenyTimeOffRequest(
      tlHodId: tlHodId,
      requestAction: requestAction,
      requestId: requestId,
      details: details,
      requestedUserId: requestedUserId,
    );
  }
}
