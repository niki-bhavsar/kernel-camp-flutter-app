import 'package:kernel_camp/data/preference/session_pref.dart';
import '../entity/time_off_list_entity.dart';
import '../entity/time_off_tracker_entity.dart';
import '../service/model/call_result.dart';
import '../service/timeoff_service.dart';

abstract interface class TimeOffRepository {
  Future<CallResult<TimeOffListEntity>> getTimeOffList();

  Future<CallResult<TimeOffTrackerEntity>> addTimeOff(
      String startDate,
      String endDate,
      int hours,
      bool isFullDay,
      int selectedTLHOd,
      String details,
      String leaveType,
      String documentFile);
}

base class TimeOffRepositoryImpl implements TimeOffRepository {
  final TimeOffService timeOffService;
  final SessionPref sessionPref;

  TimeOffRepositoryImpl(this.timeOffService, this.sessionPref);

  @override
  Future<CallResult<TimeOffListEntity>> getTimeOffList() async {
    return await timeOffService.getTimeOffList();
  }

  @override
  Future<CallResult<TimeOffTrackerEntity>> addTimeOff(
      String startDate,
      String endDate,
      int hours,
      bool isFullDay,
      int selectedTLHOd,
      String details,
      String leaveType,
      String documentFile) async {
    return await timeOffService.addTimeOff(startDate, endDate, hours, isFullDay,
        selectedTLHOd, details, leaveType, documentFile);
  }
}
