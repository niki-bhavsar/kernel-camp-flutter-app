import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/env.dart';
import 'package:kernel_camp/data/client/http_client.dart';
import 'package:kernel_camp/data/entity/time_tracker_entity.dart';
import '../entity/model/project.dart';
import '../entity/model/task.dart';
import '../entity/model/time_card.dart';
import '../entity/project_list_entity.dart';
import '../entity/task_list_entity.dart';
import '../entity/time_card_list_entity.dart';
import '../preference/session_pref.dart';
import 'base_service.dart';

class TimeCardService extends BaseService {

  Future<List<TimeCard>> getTimeCardData(String startDate, String endDate, String projectId)  async {
    final uri = Uri.parse("${Environment.baseUrl}?route=api/dev/getTimeCardData");
    final Map<String, String> params = {};

    final sessionPref = GetIt.instance.get<SessionPref>();

    params["user_id"] =  sessionPref.getUserId();
    params["start_date"] = startDate;
    params["end_date"] = endDate;
    params["project_id"] = projectId;

    final response = await HttpClient.client.post(uri, body: params);
    handleErrorResponse(response);
    final timeCardListEntity = TimeCardListEntity.fromRawJson(response.body);
    return timeCardListEntity.timeCardList;
  }

  Future<List<Project>> getProjects() async {
    final uri = Uri.parse("${Environment.baseUrl}?route=api/dev/getProjects&includedicontinueprj=false");
    final response = await HttpClient.client.get(uri);
    handleErrorResponse(response);
    final projectListEntity = ProjectListEntity.fromRawJson(response.body);
    return projectListEntity.projectList;
  }

  Future<List<Task>> getProjectTask(String projectId) async {
    final uri = Uri.parse("${Environment.baseUrl}?route=api/dev/getProjectTasks&project_id=$projectId");
    final response = await HttpClient.client.get(uri);
    handleErrorResponse(response);
    final projectListEntity = TaskListEntity.fromRawJson(response.body);
    return projectListEntity.taskList;
  }

  Future<TimeTrackerEntity> manageTimeTrackerEntry(String trackerId, String projectId, String taskId, String taskTitle, String taskDesc, String taskDate, String taskHours) async {
    final uri = Uri.parse("${Environment.baseUrl}?route=api/dev/manageTimeTrackerEntry");
    final sessionPref = GetIt.instance.get<SessionPref>();
    final params = {};
    params["project_id"] = projectId;
    params["task_id"] = taskId;
    params["task_title"] = taskTitle;
    params["task_desc"] = taskDesc;
    params["task_date"] = taskDate;
    params["task_hours"] = taskHours;
    params["user_id"] =  sessionPref.getUserId();
    params["time_tracker_id"] = trackerId;
    final response = await HttpClient.client.post(uri, body: params);
    handleErrorResponse(response);
    return timeTrackerEntityFromJson(response.body);
  }
}
