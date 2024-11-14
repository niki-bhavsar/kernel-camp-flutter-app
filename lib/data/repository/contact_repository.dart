import 'package:kernel_camp/data/entity/profile_update_entity.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/contact_service.dart';

import '../../util/intl_util.dart';
import '../entity/contact_entity.dart';
import '../entity/contact_list_entity.dart';
import '../entity/expertise_entity.dart';
import '../entity/expertise_list_entity.dart';
import '../service/model/call_result.dart';

abstract interface class ContactRepository {
  Future<CallResult<ContactEntity>> getProfile();

  Future<CallResult<ContactListEntity>> getContacts();

  Future<CallResult<ContactEntity>> getContact(String contactId);

  Future<CallResult<ExpertiseListEntity>> getExpertise(String contactId);

  Future<CallResult<ExpertiseEntity>> saveExpertise(List<Map<String, String>> expertiseList);

  Future<Map<String, dynamic>> getUserPreference(String userId);

  Future<CallResult<ProfileUpdateEntity>> updateProfile(Map<String, dynamic> param);

  Future<CallResult<ProfileUpdateEntity>> updateProfileImage(String imagePath);
}

base class ContactRepositoryImpl implements ContactRepository {
  final ContactService contactService;

  final SessionPref sessionPref;

  ContactRepositoryImpl(this.contactService, this.sessionPref);

  @override
  Future<CallResult<ContactEntity>> getProfile() async {
    CallResult<ContactEntity> response = await contactService.getProfile();
    if (response is Success<ContactEntity>) {
      final contact = response.data.contact;
      sessionPref.setUserId(contact.id ?? "");
      sessionPref.setUserRole(contact.userRole ?? "");
      sessionPref.setUserName(contact.fullName());
      sessionPref.setUserDepartment(contact.department ?? "");
      sessionPref.setUserRole(contact.userRole ?? "");
      sessionPref.setUserAge(IntlUtil.getAge(contact.birthDate) ?? 0);
      sessionPref.setUserImage(contact.image ?? "");
    }
    return response;
  }

  @override
  Future<CallResult<ContactListEntity>> getContacts() {
    return contactService.getContacts();
  }

  @override
  Future<CallResult<ContactEntity>> getContact(String contactId) {
    return contactService.getContact(contactId);
  }

  @override
  Future<CallResult<ExpertiseListEntity>> getExpertise(String contactId) {
    return contactService.getExpertise(contactId);
  }

  @override
  Future<CallResult<ExpertiseEntity>> saveExpertise(List<Map<String, String>> expertiseList) {
    return contactService.saveExpertise(expertiseList);
  }

  @override
  Future<Map<String, dynamic>> getUserPreference(String userId) {
    return contactService.getUserPreference(userId);
  }

  @override
  Future<CallResult<ProfileUpdateEntity>> updateProfile(
    Map<String, dynamic> param,
  ) async {
    return contactService.updateProfile(param);
  }

  @override
  Future<CallResult<ProfileUpdateEntity>> updateProfileImage(
    String imagePath,
  ) async {
    final response = await contactService.updateProfileImage(imagePath);

    return response;
    // if (response is Success<ProfileUpdateEntity>) {
    //   //userCubit.state?.profileImageUrl = response.data.contact.image;
    // }
  }
}
