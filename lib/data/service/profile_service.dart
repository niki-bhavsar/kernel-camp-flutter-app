import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/entity/expertise_entity.dart';
import 'package:kernel_camp/data/entity/expertise_list_entity.dart';
import 'package:kernel_camp/data/entity/model/base_entity.dart';

import '../entity/change_password_entity.dart';
import '../entity/device_list_entity.dart';
import '../entity/leave_info_entity.dart';
import '../preference/session_pref.dart';
import 'base_service.dart';
import 'model/call_result.dart';

class ProfileService extends BaseService {
  Future<CallResult<BaseEntity>> logout() {
    final uri = toApiUri("apiv2/auth/logout");
    return safePostApiCall(uri: uri, jsonParser: baseEntityFromJson, params: {});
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

  Future<CallResult<BaseEntity>> updateProfile(Map<String, dynamic> param) {
    final uri = toApiUri("apiv2/profile/update");
    return safePostApiCall<BaseEntity>(
      uri: uri,
      params: param,
      jsonParser: baseEntityFromJson,
    );
  }

  Future<CallResult<BaseEntity>> updateProfileImage(String imagePath) {
    final uri = toApiUri("apiv2/profile/changeAvatar");

    final files = <String, String>{
      "profile_pic": imagePath,
    };

    return safeMultipartApiCall<BaseEntity>(
      uri: uri,
      files: files,
      jsonParser: baseEntityFromJson,
    );
  }

  Future<CallResult<ExpertiseEntity>> saveExpertise(List<Map<String, String>> expertiseList) {
    final uri = toApiUri("apiv2/profile/expertise");
    expertiseList.removeAt(0);
    final params = <String, dynamic>{"expertise": expertiseList};
    return safePutApiCall(
      uri: uri,
      params: params,
      jsonParser: expertiseEntityFromJson,
      contentType: "application/json",
    );
  }

  Future<CallResult<ExpertiseListEntity>> getExpertise(String contactId) {
    final uri = toApiUri(
      "apiv2/profile/expertise",
      params: {
        'user_id': contactId,
      },
    );
    return safeGetApiCall(
      uri: uri,
      jsonParser: expertiseListEntityFromJson,
    );
  }

  Future<CallResult<LeaveInfoEntity>> getEmployeeLeaveInfo(String contactId) {
    final uri = toApiUri(
      "apiv2/timeoff_tracker/getEmployeeLeaveInfo",
      params: {
        'user_id': contactId,
      },
    );
    return safeGetApiCall(
      uri: uri,
      jsonParser: leaveInfoEntityFromJson,
    );
  }
}
