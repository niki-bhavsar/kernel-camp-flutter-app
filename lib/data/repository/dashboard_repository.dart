import 'package:kernel_camp/data/entity/dashboard_entity.dart';
import 'package:kernel_camp/data/entity/holiday_list_entity.dart';
import 'package:kernel_camp/data/service/dashboard_service.dart';
import 'package:kernel_camp/util/intl_util.dart';

import '../entity/calendar_holiday_list_entity.dart';
import '../service/model/call_result.dart';

abstract interface class DashboardRepository {
  Future<CallResult<DashboardEntity>> getDashboardData();

  Future<CallResult<CalendarEventListEntity>> getCalendarEvents(
    String startDate,
    String endDate,
  );

  Future<CallResult<CalendarEventListEntity>> getTodayCalendarEvents();

  Future<CallResult<HolidayListEntity>> getHolidays(String officeId, String year);
}

base class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardService dashboardService;

  DashboardRepositoryImpl({
    required this.dashboardService,
  });

  @override
  Future<CallResult<DashboardEntity>> getDashboardData() {
    String date = IntlUtil.convertDateToSting(DateTime.now()) ?? "";
    return dashboardService.getDashboard(date);
  }

  @override
  Future<CallResult<CalendarEventListEntity>> getCalendarEvents(
    String startDate,
    String endDate,
  ) {
    return dashboardService.getCalendarEvent(startDate, endDate);
  }

  @override
  Future<CallResult<CalendarEventListEntity>> getTodayCalendarEvents() {
    String date = IntlUtil.convertDateToSting(DateTime.now()) ?? "";
    return getCalendarEvents(date, date);
  }

  @override
  Future<CallResult<HolidayListEntity>> getHolidays(String officeId, String year) {
    return dashboardService.getHolidays(officeId, year);
  }
}
