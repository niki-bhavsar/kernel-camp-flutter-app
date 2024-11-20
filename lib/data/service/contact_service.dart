import 'package:kernel_camp/data/entity/contact_entity.dart';
import 'package:kernel_camp/data/entity/contact_list_entity.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

import 'base_service.dart';

class ContactService extends BaseService {
  Future<CallResult<ContactEntity>> getProfile() {
    final uri = toApiUri("apiv2/contact/getProfile");
    return safeGetApiCall(
      uri: uri,
      jsonParser: contactEntityFromJson,
    );
  }

  Future<CallResult<ContactListEntity>> getContacts() {
    final uri = toApiUri("apiv2/contact/get");
    return safeGetApiCall(
      uri: uri,
      jsonParser: contactListEntityFromJson,
    );
  }

  Future<CallResult<ContactEntity>> getContact(String contactId) {
    final uri = toApiUri("apiv2/contact/get", params: {'user_id': contactId});
    return safeGetApiCall(
      uri: uri,
      jsonParser: contactEntityFromJson,
    );
  }
}
