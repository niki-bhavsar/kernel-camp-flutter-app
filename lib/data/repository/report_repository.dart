
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/data/service/report_service.dart';

import '../entity/active_project_timesheet_list_entity.dart';
import '../entity/developer_report_list_entity.dart';

abstract interface class ReportRepository {
  Future<CallResult<DeveloperReportListEntity>> getTimeTrackerByDeveloperHours(
      String startDate,
      String endDate,
      );
  Future<CallResult<ActiveProjectTimesheetListEntity>> getTimeSheetByActiveProjects(
      String startDate,
      String endDate,
      );
}

base class ReportRepositoryImpl implements ReportRepository {
  final ReportService reportService;
  final SessionPref sessionPref;

  ReportRepositoryImpl({required this.reportService, required this.sessionPref});

  @override
  Future<CallResult<DeveloperReportListEntity>> getTimeTrackerByDeveloperHours(
      String startDate,
      String endDate,
      ) {
    return reportService.getTimeTrackerByDeveloperHours(startDate, endDate);
  }

  @override
  Future<CallResult<ActiveProjectTimesheetListEntity>> getTimeSheetByActiveProjects(
      String startDate,
      String endDate,
      ) {
    return reportService.getTimeSheetByActiveProjects(startDate, endDate);
  }
}
