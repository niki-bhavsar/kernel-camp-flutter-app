
import 'package:kernel_camp/app/env.dart';
import 'package:kernel_camp/data/entity/contact_entity.dart';
import 'package:kernel_camp/data/entity/contact_list_entity.dart';
import 'package:kernel_camp/data/entity/expertise_list_entity.dart';
import '../entity/expertise_entity.dart';
import 'base_service.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

class ContactService extends BaseService {

  Future<CallResult<ContactEntity>> getProfile() async {
    final uri = Uri.parse("${Environment.baseUrl}?route=apiv2/contact/getProfile");
    return safeGetApiCall(
        uri: uri,
        jsonParser: contactEntityFromJson,
      requiredLogin: true
    );
  }

  Future<CallResult<ContactListEntity>> getContacts() async {
    final uri = Uri.parse("${Environment.baseUrl}?route=apiv2/contact/get");
    return safeGetApiCall(
        uri: uri,
        jsonParser: contactListEntityFromJson,
        requiredLogin: true
    );
  }

  Future<CallResult<ContactEntity>> getContact(String contactId) async {
    final uri = Uri.parse("${Environment.baseUrl}?route=apiv2/contact/get&user_id=$contactId");
    return safeGetApiCall(
        uri: uri,
        jsonParser: contactEntityFromJson,
        requiredLogin: true
    );
  }

  Future<CallResult<ExpertiseListEntity>> getExpertise(String contactId) async {
    final uri = Uri.parse("${Environment.baseUrl}?route=apiv2/profile/expertise&user_id=$contactId");
    return safeGetApiCall(
        uri: uri,
        jsonParser: expertiseListEntityFromJson,
        requiredLogin: true
    );
  }

  Future<CallResult<ExpertiseEntity>> saveExpertise(List<Map<String, String>> expertiseList) async {
    final uri = Uri.parse("${Environment.baseUrl}?route=apiv2/profile/expertise");
    expertiseList.removeAt(0);

    final params = <String, dynamic>{"expertise": expertiseList};

    return safePutApiCall(
        uri: uri,
        params: params,
        jsonParser: expertiseEntityFromJson,
      requiredLogin: true
    );
  }
}
