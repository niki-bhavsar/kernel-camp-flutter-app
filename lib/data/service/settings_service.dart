import 'package:kernel_camp/app/env.dart';
import 'package:kernel_camp/data/client/http_client.dart';
import 'package:kernel_camp/data/entity/holiday_list_entity.dart';
import 'package:kernel_camp/data/entity/model/holiday.dart';
import 'package:kernel_camp/data/entity/model/project.dart';
import 'package:kernel_camp/data/entity/model/task.dart';
import 'package:kernel_camp/data/entity/model/time_card.dart';
import 'package:kernel_camp/data/entity/project_list_entity.dart';
import 'package:kernel_camp/data/entity/task_list_entity.dart';
import 'package:kernel_camp/data/entity/time_card_list_entity.dart';
import 'package:kernel_camp/data/entity/time_off_list_entity.dart';
import 'base_service.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:get_it/get_it.dart';

class SettingsService extends BaseService {

  Future<List<Holiday>> getHolidays(String officeId, String year) async {
    final uri = Uri.parse("${Environment.baseUrl}?route=apiv2/calendar/getHoliday&office_id=$officeId&year=$year");
    final response = await HttpClient.client.get(uri);
    handleErrorResponse(response);
    final holidayListEntity = HolidayListEntity.fromRawJson(response.body);
    return holidayListEntity.holidayList;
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

  Future<TimeOffListEntity> getTimeOffList() async {
    int currentYear = DateTime.now().year;
    final uri = Uri.parse("${Environment.baseUrl}?route=apiv2/timeoff_tracker/getTimeOffs&year=$currentYear");
    final response = await HttpClient.client.get(uri);
    handleErrorResponse(response);
    final timeOffListEntity = TimeOffListEntity.fromRawJson(response.body);
    return timeOffListEntity;
  }





}
