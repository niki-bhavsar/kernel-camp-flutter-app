import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/env.dart';
import 'package:kernel_camp/data/entity/time_tracker_entity.dart';
import '../entity/project_list_entity.dart';
import '../entity/task_list_entity.dart';
import '../entity/time_card_list_entity.dart';
import '../preference/session_pref.dart';
import 'base_service.dart';
import 'model/call_result.dart';

class TimeCardService extends BaseService {
  Future<CallResult<TimeCardListEntity>> getTimeCardData(
      String startDate, String endDate, String projectId) async {
    final uri =
        Uri.parse("${Environment.baseUrl}?route=api/dev/getTimeCardData");
    final Map<String, String> params = {};

    final sessionPref = GetIt.instance.get<SessionPref>();

    params["user_id"] = sessionPref.getUserId();
    params["start_date"] = startDate;
    params["end_date"] = endDate;
    params["project_id"] = projectId;

    return safePostApiCall(
        uri: uri,
        params: params,
        jsonParser: timeCardListEntityFromJson,
        requiredLogin: true);
  }

  Future<CallResult<ProjectListEntity>> getProjects() async {
    final uri = Uri.parse(
        "${Environment.baseUrl}?route=api/dev/getProjects&includedicontinueprj=false");
    return safeGetApiCall(
        uri: uri, jsonParser: projectListEntityFromJson, requiredLogin: true);
  }

  Future<CallResult<TaskListEntity>> getProjectTask(String projectId) async {
    final uri = Uri.parse(
        "${Environment.baseUrl}?route=api/dev/getProjectTasks&project_id=$projectId");
    return safeGetApiCall(
        uri: uri, jsonParser: taskListEntityFromJson, requiredLogin: true);
  }

  Future<CallResult<TimeTrackerEntity>> manageTimeTrackerEntry(
      String trackerId,
      String projectId,
      String taskId,
      String taskTitle,
      String taskDesc,
      String taskDate,
      String taskHours) async {
    final uri = Uri.parse(
        "${Environment.baseUrl}?route=api/dev/manageTimeTrackerEntry");
    final sessionPref = GetIt.instance.get<SessionPref>();
    Map<String, dynamic> params = {};
    params["project_id"] = projectId;
    params["task_id"] = taskId;
    params["task_title"] = taskTitle;
    params["task_desc"] = taskDesc;
    params["task_date"] = taskDate;
    params["task_hours"] = taskHours;
    params["user_id"] = sessionPref.getUserId();
    params["time_tracker_id"] = trackerId;
    return safePostApiCall(
        uri: uri,
        params: params,
        jsonParser: timeTrackerEntityFromJson,
        requiredLogin: true);
  }
}
