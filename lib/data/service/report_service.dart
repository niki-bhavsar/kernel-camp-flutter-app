import '../entity/active_project_timesheet_list_entity.dart';
import '../entity/developer_report_list_entity.dart';
import 'base_service.dart';
import 'model/call_result.dart';

class ReportService extends BaseService {
  Future<CallResult<DeveloperReportListEntity>> getTimeTrackerByDeveloperHours(
      String startDate, String endDate) {
    final uri = toApiUri("apiv2/time_tracker/getTimeSheetByDeveloperHours",
        params: {"start_date": startDate, "end_date": endDate});

    return safeGetApiCall(uri: uri, jsonParser: developerReportListEntityFromJson);
  }

  Future<CallResult<ActiveProjectTimesheetListEntity>> getTimeSheetByActiveProjects(
      String startDate, String endDate) {
    final uri = toApiUri("apiv2/time_tracker/getTimeSheetByActiveProjects",
        params: {"start_date": startDate, "end_date": endDate});

    return safeGetApiCall(uri: uri, jsonParser: activeProjectTimesheetListEntityFromJson);
  }
}