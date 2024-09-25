import 'package:kernel_camp/data/entity/dashboard_entity.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/dashboard_service.dart';
import 'package:kernel_camp/util/intl_util.dart';

import '../entity/calendar_holiday_list_entity.dart';
import '../entity/contact_list_entity.dart';
import '../service/model/call_result.dart';

abstract interface class DashboardRepository {
  Future<CallResult<DashboardEntity>> getDashboardData();

  Future<CallResult<CalendarEventListEntity>> getCalendarEvents(
    String startDate,
    String endDate,
  );

  Future<CallResult<CalendarEventListEntity>> getTodayCalendarEvents();

  Future<CallResult<ContactListEntity>> getContacts();
}

base class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardService dashboardService;
  final SessionPref sessionPref;

  DashboardRepositoryImpl(this.dashboardService, this.sessionPref);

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
  Future<CallResult<ContactListEntity>> getContacts() {
    return dashboardService.getContacts();
  }
}
