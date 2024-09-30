import 'package:kernel_camp/data/entity/change_password_entity.dart';
import 'package:kernel_camp/data/entity/model/base_entity.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/settings_service.dart';

import '../entity/device_list_entity.dart';
import '../entity/holiday_list_entity.dart';
import '../service/model/call_result.dart';

abstract interface class SettingRepository {
  Future<bool> logout();
  Future<CallResult<BaseEntity>> logoutLinkedDevices(String authToken);

  Future<CallResult<HolidayListEntity>> getHolidays(String officeId, String year);
  Future<CallResult<DeviceListEntity>> getLinkedDevices();

  Future<CallResult<ChangePasswordEntity>> changePassword(
      String currentPassword, String newPassword);

  Future<void> saveUserPreference(bool showBirthDate);
  Future<Map<String, dynamic>> getUserPreference(String userId);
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
  Future<CallResult<BaseEntity>> logoutLinkedDevices(String deviceId) async {
    return settingsService.logoutLinkedDevices(deviceId);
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

  @override
  Future<CallResult<DeviceListEntity>> getLinkedDevices() {
    return settingsService.getLinkedDevices();
  }

  @override
  Future<void> saveUserPreference(bool showBirthDate) {
    return settingsService.saveUserPreference(showBirthDate);
  }

  @override
  Future<Map<String, dynamic>> getUserPreference(String userId) {
    return settingsService.getUserPreference(userId);
  }
}
