import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/contact_hive.dart';
import 'package:kernel_camp/data/service/contact_service.dart';
import 'package:kernel_camp/extension/collections_extension.dart';

import '../../util/intl_util.dart';
import '../entity/contact_entity.dart';
import '../entity/contact_list_entity.dart';
import '../service/model/call_result.dart';

abstract interface class ContactRepository {
  Contact getContact();

  Contact getCacheContact(String contactId);

  List<Contact> getCacheContacts();

  Map<String?, Contact> getCacheContactsMap();

  List<Contact> getCacheVadodaraOfficeContacts();

  Future<CallResult<ContactEntity>> getProfile();

  Future<CallResult<List<Contact>>> getContacts();

  Future<CallResult<Contact>> getContactById(String contactId);
}

base class ContactRepositoryImpl implements ContactRepository {
  final ContactService contactService;
  final SessionPref sessionPref;

  ContactRepositoryImpl({
    required this.contactService,
    required this.sessionPref,
  });

  @override
  List<Contact> getCacheContacts() {
    return ContactHive.instance.getAll();
  }

  @override
  Map<String?, Contact> getCacheContactsMap() {
    return getCacheContacts().associateBy((contact) => contact.id);
  }

  @override
  List<Contact> getCacheVadodaraOfficeContacts() {
    List<Contact> contactList =
        getCacheContacts().where((emp) => emp.officeLocation == "2").toList();
    contactList.sort((a, b) => a.firstName!.compareTo(b.firstName ?? ""));
    return contactList;
  }

  @override
  Contact getContact() {
    return getCacheContacts().where((emp) => emp.id == sessionPref.getUserId()).first;
  }

  @override
  Contact getCacheContact(String contactId) {
    return getCacheContacts().where((emp) => emp.id == contactId).first;
  }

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
  Future<CallResult<List<Contact>>> getContacts() async {
    CallResult<ContactListEntity> response = await contactService.getContacts();

    if (response is Success<ContactListEntity>) {
      final contactList = response.data.contactList;
      final filteredList = contactList.where((e) => e.userRole != "Contractor").toList();
      ContactHive.instance.save(filteredList);
      return Success(filteredList);
    } else if (response is Failure<ContactListEntity>) {
      List<Contact> cacheList = ContactHive.instance.getAll();
      if (cacheList.isNotEmpty) {
        return Success(cacheList);
      }
      return Failure(
        response.message,
        code: response.code,
        error: response.error,
        entity: response.entity,
      );
    }
    return Success([]);
  }

  @override
  Future<CallResult<Contact>> getContactById(String contactId) async {
    CallResult<ContactEntity> response = await contactService.getContact(contactId);
    if (response is Success<ContactEntity>) {
      final contact = response.data.contact;
      ContactHive.instance.update(contact);
      return Success(contact);
    } else if (response is Failure<ContactEntity>) {
      Contact? contact = ContactHive.instance.find(contactId);
      if (contact != null) {
        return Success(contact);
      }
      return Failure(
        response.message,
        code: response.code,
        error: response.error,
        entity: response.entity,
      );
    }
    return Failure("");
  }
}
