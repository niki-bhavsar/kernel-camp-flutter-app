import 'package:kernel_camp/data/entity/change_password_entity.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/settings_service.dart';

import '../entity/holiday_list_entity.dart';
import '../service/model/call_result.dart';

abstract interface class SettingRepository {
  Future<bool> logout();

  Future<CallResult<HolidayListEntity>> getHolidays(String officeId, String year);

  Future<CallResult<ChangePasswordEntity>> changePassword(
      String currentPassword, String newPassword);
}

base class SettingRepositoryImpl implements SettingRepository {
  final SessionPref sessionPref;
  final SettingsService settingsService;

  SettingRepositoryImpl(this.sessionPref, this.settingsService);

  @override
  Future<bool> logout() async {
    await settingsService.logout();
    sessionPref.clear();
    sessionPref.setLoggedIn(false);
    return true;
  }

  @override
  Future<CallResult<HolidayListEntity>> getHolidays(String officeId, String year) {
    return settingsService.getHolidays(officeId, year);
  }

  @override
  Future<CallResult<ChangePasswordEntity>> changePassword(
    String currentPassword,
    String newPassword,
  ) {
    return settingsService.changePassword(currentPassword, newPassword);
  }
}
