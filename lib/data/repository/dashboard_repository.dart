import 'package:http/http.dart';
import 'package:kernel_camp/data/entity/dashboard_entity.dart';
import 'package:kernel_camp/data/entity/model/calendar_event.dart';
import 'package:kernel_camp/data/entity/model/call_result.dart';
import 'package:kernel_camp/data/exception/http_exception.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/dashboard_service.dart';

abstract interface class DashboardRepository {
  Future<CallResult<DashboardEntity>> getDashboardData();

  Future<CallResult<List<CalendarEvent>>> getCalendarEvents(String startDate, String endDate);
}

base class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardService dashboardService;
  final SessionPref sessionPref;

  DashboardRepositoryImpl(this.dashboardService, this.sessionPref);

  @override
  Future<CallResult<DashboardEntity>> getDashboardData() async {
    try {
      final response = await dashboardService.getDashboard();

      return Success(response);
    } on HttpException catch (ex) {
      return Failure(ex.cause);
    } on ClientException catch (ex) {
      return Failure(ex.message);
    }
  }

  @override
  Future<CallResult<List<CalendarEvent>>> getCalendarEvents(String startDate, String endDate) async {
    try {
      final response = await dashboardService.getCalendarEvent(startDate, endDate);
      return Success(response);
    } on HttpException catch (ex) {
      return Failure(ex.cause);
    } catch (ex, stacktrace) {
      return Failure('Something went wrong: $ex $stacktrace');
    }
  }
}
