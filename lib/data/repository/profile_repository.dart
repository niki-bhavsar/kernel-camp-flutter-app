import 'package:kernel_camp/data/entity/change_password_entity.dart';
import 'package:kernel_camp/data/entity/expertise_entity.dart';
import 'package:kernel_camp/data/entity/expertise_list_entity.dart';
import 'package:kernel_camp/data/entity/model/base_entity.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/service/profile_service.dart';

import '../entity/device_list_entity.dart';
import '../entity/leave_info_entity.dart';
import '../service/model/call_result.dart';

abstract interface class ProfileRepository {
  Future<bool> logout();

  Future<CallResult<BaseEntity>> logoutLinkedDevices(String authToken);

  Future<CallResult<DeviceListEntity>> getLinkedDevices();

  Future<CallResult<ChangePasswordEntity>> changePassword(
    String currentPassword,
    String newPassword,
  );

  Future<void> saveUserPreference(bool showBirthDate);

  Future<Map<String, dynamic>> getUserPreference(String userId);

  Future<CallResult<ExpertiseListEntity>> getExpertise(String contactId);

  Future<CallResult<ExpertiseEntity>> saveExpertise(List<Map<String, String>> expertiseList);

  Future<CallResult<BaseEntity>> updateProfile(Map<String, dynamic> param);

  Future<CallResult<BaseEntity>> updateProfileImage(String imagePath);

  Future<CallResult<LeaveInfoEntity>> getEmployeeLeaveInfo(String contactId);
}

base class ProfileRepositoryImpl implements ProfileRepository {
  final SessionPref sessionPref;
  final ProfileService profileService;
  final ContactRepository contactRepository;

  ProfileRepositoryImpl({
    required this.sessionPref,
    required this.profileService,
    required this.contactRepository,
  });

  @override
  Future<bool> logout() async {
    await profileService.logout();
    sessionPref.clear();
    sessionPref.setLoggedIn(false);
    return true;
  }

  @override
  Future<CallResult<BaseEntity>> logoutLinkedDevices(String deviceId) async {
    return profileService.logoutLinkedDevices(deviceId);
  }

  @override
  Future<CallResult<ChangePasswordEntity>> changePassword(
    String currentPassword,
    String newPassword,
  ) {
    return profileService.changePassword(currentPassword, newPassword);
  }

  @override
  Future<CallResult<DeviceListEntity>> getLinkedDevices() {
    return profileService.getLinkedDevices();
  }

  @override
  Future<void> saveUserPreference(bool showBirthDate) {
    return profileService.saveUserPreference(showBirthDate);
  }

  @override
  Future<Map<String, dynamic>> getUserPreference(String userId) {
    return profileService.getUserPreference(userId);
  }

  @override
  Future<CallResult<ExpertiseEntity>> saveExpertise(List<Map<String, String>> expertiseList) {
    return profileService.saveExpertise(expertiseList);
  }

  @override
  Future<CallResult<ExpertiseListEntity>> getExpertise(String contactId) {
    return profileService.getExpertise(contactId);
  }

  @override
  Future<CallResult<BaseEntity>> updateProfile(
    Map<String, dynamic> param,
  ) async {
    return profileService.updateProfile(param);
  }

  @override
  Future<CallResult<BaseEntity>> updateProfileImage(
    String imagePath,
  ) async {
    final response = await profileService.updateProfileImage(imagePath);
    if (response is Success<BaseEntity>) {
      await contactRepository.getProfile();
    }
    return response;
  }

  @override
  Future<CallResult<LeaveInfoEntity>> getEmployeeLeaveInfo(String contactId) {
    return profileService.getEmployeeLeaveInfo(contactId);
  }
}
