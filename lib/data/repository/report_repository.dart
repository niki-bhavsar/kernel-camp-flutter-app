import 'package:kernel_camp/data/entity/billable_hours_by_developer.dart';
import 'package:kernel_camp/data/entity/leave_report_entity.dart';
import 'package:kernel_camp/data/entity/missing_hours_by_developer.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/data/service/report_service.dart';

import '../entity/active_client_timesheet_list_entity.dart';
import '../entity/active_project_timesheet_list_entity.dart';
import '../entity/project_timesheet_entity.dart';

abstract interface class ReportRepository {
  Future<CallResult<MissingHoursByDeveloperEntity>> getMissingHoursByDeveloper(
    String startDate,
    String endDate,
  );

  Future<CallResult<BillableHoursByDeveloperEntity>> getBillableHoursByDeveloper(
    String startDate,
    String endDate,
  );

  Future<CallResult<ActiveProjectTimesheetListEntity>> getTimeSheetByActiveProjects(
    String startDate,
    String endDate,
  );

  Future<CallResult<ProjectTimesheetEntity>> getTimeSheetByProjectHours(
    String startDate,
    String endDate,
    String projectId,
  );

  Future<CallResult<ActiveClientTimesheetListEntity>> getTimeSheetByActiveClients(
    String startDate,
    String endDate,
  );

  Future<CallResult<ActiveProjectTimesheetListEntity>> getTimeSheetByClientProjectHours(
    String startDate,
    String endDate,
    String clientId,
  );

  Future<CallResult<LeaveReportEntity>> getEmployeeLeaveReport(int year);
}

base class ReportRepositoryImpl implements ReportRepository {
  final ReportService reportService;
  final SessionPref sessionPref;

  ReportRepositoryImpl({required this.reportService, required this.sessionPref});

  @override
  Future<CallResult<MissingHoursByDeveloperEntity>> getMissingHoursByDeveloper(
    String startDate,
    String endDate,
  ) {
    return reportService.getMissingHoursByDeveloper(startDate, endDate);
  }

  @override
  Future<CallResult<BillableHoursByDeveloperEntity>> getBillableHoursByDeveloper(
    String startDate,
    String endDate,
  ) {
    return reportService.getBillableHoursByDeveloper(startDate, endDate);
  }

  @override
  Future<CallResult<ActiveProjectTimesheetListEntity>> getTimeSheetByActiveProjects(
    String startDate,
    String endDate,
  ) {
    return reportService.getTimeSheetByActiveProjects(startDate, endDate);
  }

  @override
  Future<CallResult<ProjectTimesheetEntity>> getTimeSheetByProjectHours(
      String startDate, String endDate, String projectId) {
    return reportService.getTimeSheetByProjectHours(startDate, endDate, projectId);
  }

  @override
  Future<CallResult<ActiveClientTimesheetListEntity>> getTimeSheetByActiveClients(
    String startDate,
    String endDate,
  ) {
    return reportService.getTimeSheetByActiveClients(startDate, endDate);
  }

  @override
  Future<CallResult<ActiveProjectTimesheetListEntity>> getTimeSheetByClientProjectHours(
      String startDate, String endDate, String clientId) {
    return reportService.getTimeSheetByClientProjectHours(startDate, endDate, clientId);
  }

  @override
  Future<CallResult<LeaveReportEntity>> getEmployeeLeaveReport(int year) {
    return reportService.getEmployeeLeaveReport(year);
  }
}
