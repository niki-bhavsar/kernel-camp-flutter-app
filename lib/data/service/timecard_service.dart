import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/entity/model/base_entity.dart';
import 'package:kernel_camp/data/entity/time_tracker_entity.dart';

import '../entity/project_list_entity.dart';
import '../entity/task_list_entity.dart';
import '../entity/time_card_list_entity.dart';
import '../preference/session_pref.dart';
import 'base_service.dart';
import 'model/call_result.dart';

class TimeCardService extends BaseService {
  Future<CallResult<TimeCardListEntity>> getTimeCardData(
    String startDate,
    String endDate,
    String projectId,
    String userId,
  ) {
    final uri = toApiUri("api/dev/getTimeCardData");
    final Map<String, String> params = {
      "user_id": userId,
      "start_date": startDate,
      "end_date": endDate,
      "project_id": projectId,
    };
    return safePostApiCall(uri: uri, params: params, jsonParser: timeCardListEntityFromJson);
  }

  Future<CallResult<ProjectListEntity>> getProjects() {
    final uri = toApiUri(
      "api/dev/getProjects",
      params: {
        "includedicontinueprj": 'false',
      },
    );
    return safeGetApiCall(uri: uri, jsonParser: projectListEntityFromJson);
  }

  Future<CallResult<TaskListEntity>> getProjectTask(String projectId) {
    final uri = toApiUri(
      "api/dev/getProjectTasks",
      params: {
        "project_id": projectId,
      },
    );
    return safeGetApiCall(uri: uri, jsonParser: taskListEntityFromJson);
  }

  Future<CallResult<TimeTrackerEntity>> manageTimeTrackerEntry(
    String trackerId,
    String projectId,
    String taskId,
    String taskTitle,
    String taskDesc,
    String taskDate,
    String taskHours,
  ) {
    final uri = toApiUri("api/dev/manageTimeTrackerEntry");
    final sessionPref = GetIt.instance.get<SessionPref>();

    Map<String, dynamic> params = {
      "project_id": projectId,
      "task_id": taskId,
      "task_title": taskTitle,
      "task_desc": taskDesc,
      "task_date": taskDate,
      "task_hours": taskHours,
      "user_id": sessionPref.getUserId(),
      "time_tracker_id": trackerId,
    };

    return safePostApiCall(uri: uri, params: params, jsonParser: timeTrackerEntityFromJson);
  }

  Future<CallResult<BaseEntity>> deleteTimeCard(String taskTrackerId) {
    final uri = toApiUri("api/dev/deleteTimeTrackerEntry");
    Map<String, dynamic> params = {
      "task_id": taskTrackerId,
    };
    return safePostApiCall(uri: uri, params: params, jsonParser: baseEntityFromJson);
  }
}
