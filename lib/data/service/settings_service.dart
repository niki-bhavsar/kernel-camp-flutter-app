import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/entity/holiday_list_entity.dart';
import 'package:kernel_camp/data/entity/model/base_entity.dart';

import '../entity/change_password_entity.dart';
import '../entity/device_list_entity.dart';
import '../preference/session_pref.dart';
import 'base_service.dart';
import 'model/call_result.dart';

class SettingsService extends BaseService {
  Future<CallResult<BaseEntity>> logout() {
    final uri = toApiUri("apiv2/auth/logout");
    return safePostApiCall(uri: uri, jsonParser: baseEntityFromJson, params: {});
  }

  Future<CallResult<BaseEntity>> logoutLinkedDevices(String deviceId) {
    final uri = toApiUri("apiv2/device_info/deleteDeviceInfo");
    return safePostApiCall(
      uri: uri,
      jsonParser: baseEntityFromJson,
      params: {
        "id": deviceId,
      },
    );
  }

  Future<CallResult<HolidayListEntity>> getHolidays(String officeId, String year) {
    final uri = toApiUri(
      "apiv2/calendar/getHoliday",
      params: {
        "office_id": officeId,
        "year": year,
      },
    );
    return safeGetApiCall(uri: uri, jsonParser: holidayListEntityFromJson);
  }

  Future<CallResult<ChangePasswordEntity>> changePassword(
    String currentPassword,
    String newPassword,
  ) {
    final uri = toApiUri("apiv2/profile/changePassword");
    final params = {
      "current_password": currentPassword,
      "new_password": newPassword,
    };
    return safePostApiCall(uri: uri, params: params, jsonParser: changePasswordEntityFromJson);
  }

  Future<CallResult<DeviceListEntity>> getLinkedDevices() {
    final sessionPref = GetIt.instance.get<SessionPref>();

    final uri = toApiUri(
      "apiv2/device_info/get",
      params: {
        "user_id": sessionPref.getUserId(),
      },
    );
    return safeGetApiCall(uri: uri, jsonParser: deviceListEntityFromJson);
  }

  Future<void> saveUserPreference(bool showBirthDate) async {
    final FirebaseFirestore fireStore = FirebaseFirestore.instance;
    final sessionPref = GetIt.instance.get<SessionPref>();
    String userId = sessionPref.getUserId();

    CollectionReference userPreference = fireStore.collection('user_preferences');
    return userPreference
        .doc(userId)
        .set({'show_birthDate': showBirthDate, 'user_id': userId})
        .then((value) {})
        .catchError((error) {});
  }

  Future<Map<String, dynamic>> getUserPreference(String userId) async {
    final FirebaseFirestore fireStore = FirebaseFirestore.instance;
    CollectionReference userPreference = fireStore.collection('user_preferences');
    var data = await userPreference.doc(userId).get();
    if (data.data() != null) {
      return data.data() as Map<String, dynamic>;
    } else {
      return {};
    }
  }
}
