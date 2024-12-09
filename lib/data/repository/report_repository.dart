import 'package:kernel_camp/data/entity/billable_hours_by_developer.dart';
import 'package:kernel_camp/data/entity/missing_hours_by_developer.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/data/service/report_service.dart';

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
}
