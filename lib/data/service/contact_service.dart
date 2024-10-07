import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kernel_camp/data/entity/contact_entity.dart';
import 'package:kernel_camp/data/entity/contact_list_entity.dart';
import 'package:kernel_camp/data/entity/expertise_list_entity.dart';
import 'package:kernel_camp/data/entity/profile_update_entity.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

import '../entity/expertise_entity.dart';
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

  Future<CallResult<ExpertiseListEntity>> getExpertise(String contactId) {
    final uri = toApiUri("apiv2/profile/expertise", params: {'user_id': contactId});
    return safeGetApiCall(
      uri: uri,
      jsonParser: expertiseListEntityFromJson,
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

  Future<CallResult<ProfileUpdateEntity>> updateProfile(Map<String, dynamic> param) {
    final uri = toApiUri("apiv2/profile/update");
    return safePostApiCall<ProfileUpdateEntity>(
      uri: uri,
      params: param,
      jsonParser: profileUpdateEntityFromJson,
    );
  }

  Future<CallResult<ProfileUpdateEntity>> updateProfileImage(String imagePath) {
    final uri = toApiUri("apiv2/profile/changeAvatar");

    final files = <String, String>{
      "profile_pic": imagePath,
    };

    return safeMultipartApiCall<ProfileUpdateEntity>(
      uri: uri,
      files: files,
      jsonParser: profileUpdateEntityFromJson,
    );
  }
}
