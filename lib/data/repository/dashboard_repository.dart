import 'package:kernel_camp/data/entity/dashboard_entity.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/dashboard_service.dart';
import '../entity/calendar_holiday_list_entity.dart';
import '../service/model/call_result.dart';

abstract interface class DashboardRepository {
  Future<CallResult<DashboardEntity>> getDashboardData();

  Future<CallResult<CalendarEventListEntity>> getCalendarEvents(
      String startDate, String endDate);
}

base class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardService dashboardService;
  final SessionPref sessionPref;

  DashboardRepositoryImpl(this.dashboardService, this.sessionPref);

  @override
  Future<CallResult<DashboardEntity>> getDashboardData() async {
    return await dashboardService.getDashboard();
  }

  @override
  Future<CallResult<CalendarEventListEntity>> getCalendarEvents(
      String startDate, String endDate) async {
    return await dashboardService.getCalendarEvent(startDate, endDate);
  }
}
