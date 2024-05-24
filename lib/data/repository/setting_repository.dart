import 'package:kernel_camp/data/entity/model/time_card.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/settings_service.dart';
import 'package:kernel_camp/data/entity/model/holiday.dart';
import 'package:kernel_camp/data/entity/model/project.dart';
import 'package:kernel_camp/data/entity/model/task.dart';
import 'package:kernel_camp/data/entity/model/call_result.dart';
import 'package:kernel_camp/data/exception/http_exception.dart';
import 'package:kernel_camp/data/entity/time_off_list_entity.dart';

abstract interface class SettingRepository {
  Future<bool> logout();
  Future<CallResult<List<Holiday>>> getHolidays(String officeId, String year);
  Future<CallResult<List<Project>>> getProjects();
  Future<CallResult<List<Task>>> getProjectTask(String projectId);
  Future<CallResult<List<TimeCard>>> getTimeCardData(String startDate, String endDate, String projectId);
  Future<CallResult<TimeOffListEntity>> getTimeOffList();
}

base class SettingRepositoryImpl implements SettingRepository {
  final SessionPref sessionPref;
  final SettingsService settingsService;

  SettingRepositoryImpl(this.sessionPref, this.settingsService);

  @override
  Future<bool> logout() async {
    sessionPref.setLoggedIn(false);
    return true;
  }

  @override
  Future<CallResult<List<Holiday>>> getHolidays(String officeId, String year) async {
    try {
      final response = await settingsService.getHolidays(officeId, year);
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
      final response = await settingsService.getProjects();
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
      final response = await settingsService.getProjectTask(projectId);
      return Success(response);
    } on HttpException catch (ex) {
      return Failure(ex.cause);
    } catch (ex, stacktrace) {
      return Failure('Something went wrong: $ex $stacktrace');
    }
  }

  @override
  Future<CallResult<List<TimeCard>>> getTimeCardData(String startDate, String endDate, String projectId) async {
    try {
      final response = await settingsService.getTimeCardData(startDate, endDate, projectId);
      return Success(response);
    } on HttpException catch (ex) {
      return Failure(ex.cause);
    } catch (ex, stacktrace) {
      return Failure('Something went wrong: $ex $stacktrace');
    }
  }

  @override
  Future<CallResult<TimeOffListEntity>> getTimeOffList() async {
    try {
      final response = await settingsService.getTimeOffList();
      return Success(response);
    } on HttpException catch (ex) {
      return Failure(ex.cause);
    } catch (ex, stacktrace) {
      return Failure('Something went wrong: $ex $stacktrace');
    }
  }
}
