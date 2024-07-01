
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/contact_service.dart';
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
        sessionPref.setUserName(contact.fullName());
        sessionPref.setUserDepartment(contact.department ?? "");
      }
      return response;
  }

  @override
  Future<CallResult<ContactListEntity>> getContacts() async {
     return await contactService.getContacts();
  }

  @override
  Future<CallResult<ContactEntity>> getContact(String contactId) async {
    return await contactService.getContact(contactId);
  }

  @override
  Future<CallResult<ExpertiseListEntity>> getExpertise(String contactId) async {
    return await contactService.getExpertise(contactId);
  }

  @override
  Future<CallResult<ExpertiseEntity>> saveExpertise(List<Map<String, String>> expertiseList) async {
    return await contactService.saveExpertise(expertiseList);
  }

}
