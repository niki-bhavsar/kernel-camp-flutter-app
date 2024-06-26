import 'package:kernel_camp/data/entity/model/expertise.dart';
import 'package:kernel_camp/data/entity/model/call_result.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/exception/http_exception.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/contact_service.dart';
import '../entity/expertise_entity.dart';

abstract interface class ContactRepository {
  Future<CallResult<List<Contact>>> getContacts();

  Future<CallResult<Contact>> getContact(String contactId);

  Future<CallResult<Contact>> getProfile();

  Future<CallResult<List<Expertise>>> getExpertise(String contactId);

  Future<CallResult<ExpertiseEntity>> saveExpertise(List<Map<String, String>> expertiseList);
}

base class ContactRepositoryImpl implements ContactRepository {
  final ContactService contactService;

  final SessionPref sessionPref;

  ContactRepositoryImpl(this.contactService, this.sessionPref);

  @override
  Future<CallResult<List<Contact>>> getContacts() async {
    try {
      final response = await contactService.getContacts();
      return Success(response);
    } on HttpException catch (ex) {
      return Failure(ex.cause, code: ex.code);
    } catch (ex) {
      return Failure('Something went wrong: $ex');
    }
  }

  @override
  Future<CallResult<Contact>> getContact(String contactId) async {
    try {
      final response = await contactService.getContact(contactId);
      return Success(response);
    } on HttpException catch (ex) {
      return Failure(ex.cause, code: ex.code);
    } catch (ex, stacktrace) {
      return Failure('Something went wrong: $ex $stacktrace');
    }
  }

  @override
  Future<CallResult<Contact>> getProfile() async {
    try {
      final contact = await contactService.getProfile();
      sessionPref.setUserId(contact.id ?? "");
      sessionPref.setUserName(contact.fullName());
      sessionPref.setUserDepartment(contact.department ?? "");
      return Success(contact);
    } on HttpException catch (ex) {
      if(ex.code == 401) {
        sessionPref.clear();
      }
      return Failure(ex.cause, code: ex.code);
    } catch (ex, stacktrace) {
      return Failure('Something went wrong: $ex $stacktrace');
    }
  }

  @override
  Future<CallResult<List<Expertise>>> getExpertise(String contactId) async {
    try {
      final response = await contactService.getExpertise(contactId);
      return Success(response);
    } on HttpException catch (ex) {
      return Failure(ex.cause);
    } catch (ex, stacktrace) {
      return Failure('Something went wrong: $ex $stacktrace');
    }
  }

  @override
  Future<CallResult<ExpertiseEntity>> saveExpertise(List<Map<String, String>> expertiseList) async {
    try {
      final response = await contactService.saveExpertise(expertiseList);
      return Success(response);
    } on HttpException catch (ex) {
      return Failure(ex.cause);
    } catch (ex, stacktrace) {
      return Failure('Something went wrong: $ex $stacktrace');
    }
  }


}
