import 'package:kernel_camp/data/entity/billable_hours_by_developer.dart';
import 'package:kernel_camp/data/entity/missing_hours_by_developer.dart';

import '../entity/active_project_timesheet_list_entity.dart';
import '../entity/project_timesheet_entity.dart';
import 'base_service.dart';
import 'model/call_result.dart';

class ReportService extends BaseService {
  Future<CallResult<MissingHoursByDeveloperEntity>> getMissingHoursByDeveloper(
    String startDate,
    String endDate,
  ) {
    final uri = toApiUri(
      "apiv2/time_tracker/getTimeSheetByDeveloperHours",
      params: {
        "start_date": startDate,
        "end_date": endDate,
      },
    );

    return safeGetApiCall(uri: uri, jsonParser: missingHoursByDeveloperEntityFromJson);
  }

  Future<CallResult<BillableHoursByDeveloperEntity>> getBillableHoursByDeveloper(
    String startDate,
    String endDate,
  ) {
    final uri = toApiUri(
      "apiv2/time_tracker/getTimeSheetByBillableHours",
      params: {
        "start_date": startDate,
        "end_date": endDate,
      },
    );

    return safeGetApiCall(uri: uri, jsonParser: billableHoursByDeveloperEntityFromJson);
  }

  Future<CallResult<ActiveProjectTimesheetListEntity>> getTimeSheetByActiveProjects(
      String startDate, String endDate) {
    final uri = toApiUri("apiv2/time_tracker/getTimeSheetByActiveProjects",
        params: {"start_date": startDate, "end_date": endDate});

    return safeGetApiCall(uri: uri, jsonParser: activeProjectTimesheetListEntityFromJson);
  }

  Future<CallResult<ProjectTimesheetEntity>> getTimeSheetByProjectHours(
      String startDate, String endDate, String projectId) {
    final uri = toApiUri("apiv2/time_tracker/getTimeSheetByProjectHours",
        params: {"start_date": startDate, "end_date": endDate, "project_id": projectId});

    return safeGetApiCall(uri: uri, jsonParser: projectTimesheetEntityFromJson);
  }
}
