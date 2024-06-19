
import 'package:kernel_camp/data/entity/change_password_entity.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/settings_service.dart';
import 'package:kernel_camp/data/entity/model/holiday.dart';
import 'package:kernel_camp/data/entity/model/call_result.dart';
import 'package:kernel_camp/data/exception/http_exception.dart';

abstract interface class SettingRepository {
  Future<bool> logout();
  Future<CallResult<List<Holiday>>> getHolidays(String officeId, String year);
  Future<CallResult<ChangePasswordEntity>> changePassword(String currentPassword, String newPassword);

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
  Future<CallResult<ChangePasswordEntity>> changePassword(String currentPassword, String newPassword)  async {
    try {
      final response = await settingsService.changePassword(currentPassword, newPassword);
      return Success(response);
    } on HttpException catch (ex) {
      return Failure(ex.cause);
    } catch (ex, stacktrace) {
      return Failure('Something went wrong: $ex $stacktrace');
    }
  }



}
