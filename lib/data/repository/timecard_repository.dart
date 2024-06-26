import 'package:kernel_camp/data/entity/model/time_card.dart';
import 'package:kernel_camp/data/entity/model/call_result.dart';
import 'package:kernel_camp/data/entity/time_tracker_entity.dart';
import 'package:kernel_camp/data/exception/http_exception.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import '../entity/model/project.dart';
import '../entity/model/task.dart';
import '../service/timecard_service.dart';

abstract interface class TimeCardRepository {
  Future<CallResult<List<TimeCard>>> getTimeCardData(String startDate, String endDate, String projectId);

  Future<CallResult<List<Project>>> getProjects();

  Future<CallResult<List<Task>>> getProjectTask(String projectId);

  Future<CallResult<TimeTrackerEntity>> manageTimeTrackerEntry(String trackerId, String projectId, String taskId, String taskTitle, String taskDesc, String taskDate, String taskHours);
}

base class TimeCardRepositoryImpl implements TimeCardRepository {
  final TimeCardService timeCardService;
  final SessionPref sessionPref;

  TimeCardRepositoryImpl(this.timeCardService, this.sessionPref);

  @override
  Future<CallResult<List<TimeCard>>> getTimeCardData(String startDate, String endDate, String projectId) async {
    try {
      final response = await timeCardService.getTimeCardData(startDate, endDate, projectId);
      return Success(response);
    } on HttpException catch (ex) {
      return Failure(ex.cause);
    } catch (ex, stacktrace) {
      return Failure('Something went wrong: $ex $stacktrace');
    }
  }
  @override
  Future<CallResult<List<Project>>> getProjects() async {
    try {
      final response = await timeCardService.getProjects();
      return Success(response);
    } on HttpException catch (ex) {
      return Failure(ex.cause);
    } catch (ex, stacktrace) {
      return Failure('Something went wrong: $ex $stacktrace');
    }
  }

  @override
  Future<CallResult<List<Task>>> getProjectTask(String projectId) async {
    try {
      final response = await timeCardService.getProjectTask(projectId);
      return Success(response);
    } on HttpException catch (ex) {
      return Failure(ex.cause);
    } catch (ex, stacktrace) {
      return Failure('Something went wrong: $ex $stacktrace');
    }
  }

  @override
  Future<CallResult<TimeTrackerEntity>> manageTimeTrackerEntry(String trackerId,String projectId, String taskId, String taskTitle, String taskDesc, String taskDate, String taskHours)  async {
    try {
      final response = await timeCardService.manageTimeTrackerEntry(trackerId, projectId, taskId, taskTitle, taskDesc, taskDate, taskHours);
      return Success(response);
    } on HttpException catch (ex) {
      return Failure(ex.cause);
    } catch (ex, stacktrace) {
      return Failure('Something went wrong: $ex $stacktrace');
    }
  }

}
