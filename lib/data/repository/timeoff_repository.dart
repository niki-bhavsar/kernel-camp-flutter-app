import 'package:kernel_camp/data/entity/model/call_result.dart';
import 'package:kernel_camp/data/exception/http_exception.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';

import '../entity/time_off_list_entity.dart';
import '../entity/time_off_tracker_entity.dart';
import '../service/timeoff_service.dart';

abstract interface class TimeOffRepository {
  Future<CallResult<TimeOffListEntity>> getTimeOffList();

  Future<CallResult<TimeOffTrackerEntity>> addTimeOff(String startDate, String endDate, int hours, bool isFullDay, int selectedTLHOd, String details, String leaveType, String documentFile);
}

base class TimeOffRepositoryImpl implements TimeOffRepository {
  final TimeOffService timeOffService;
  final SessionPref sessionPref;

  TimeOffRepositoryImpl(this.timeOffService, this.sessionPref);

  @override
  Future<CallResult<TimeOffListEntity>> getTimeOffList() async {
    try {
      final response = await timeOffService.getTimeOffList();
      return Success(response);
    } on HttpException catch (ex) {
      return Failure(ex.cause);
    } catch (ex, stacktrace) {
      return Failure('Something went wrong: $ex $stacktrace');
    }
  }

  @override
  Future<CallResult<TimeOffTrackerEntity>> addTimeOff(String startDate, String endDate, int hours, bool isFullDay, int selectedTLHOd, String details, String leaveType, String documentFile) async {
    try {
      final response = await timeOffService.addTimeOff(startDate, endDate, hours, isFullDay, selectedTLHOd, details, leaveType, documentFile);
      return Success(response);
    } on HttpException catch (ex) {
      return Failure(ex.cause);
    } catch (ex, stacktrace) {
      return Failure('Something went wrong: $ex $stacktrace');
    }
  }
}
