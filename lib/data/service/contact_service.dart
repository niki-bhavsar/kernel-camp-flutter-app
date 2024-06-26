import 'dart:convert';
import 'package:kernel_camp/app/env.dart';
import 'package:kernel_camp/data/client/http_client.dart';
import 'package:kernel_camp/data/entity/contact_entity.dart';
import 'package:kernel_camp/data/entity/contact_list_entity.dart';
import 'package:kernel_camp/data/entity/expertise_list_entity.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/entity/model/expertise.dart';
import '../entity/expertise_entity.dart';
import 'base_service.dart';

class ContactService extends BaseService {
  Future<Contact> getProfile() async {
    final uri = Uri.parse("${Environment.baseUrl}?route=apiv2/contact/getProfile");
    final response = await HttpClient.client.get(uri);
    handleErrorResponse(response);
    return ContactEntity.fromRawJson(response.body).contact;
  }

  Future<List<Contact>> getContacts() async {
    final uri = Uri.parse("${Environment.baseUrl}?route=apiv2/contact/get");
    final response = await HttpClient.client.get(uri);
    handleErrorResponse(response);
    final contactListEntity = ContactListEntity.fromRawJson(response.body);
    return contactListEntity.contactList;
  }

  Future<Contact> getContact(String contactId) async {
    final uri = Uri.parse("${Environment.baseUrl}?route=apiv2/contact/get&user_id=$contactId");
    final response = await HttpClient.client.get(uri);
    handleErrorResponse(response);
    return ContactEntity.fromRawJson(response.body).contact;
  }

  Future<List<Expertise>> getExpertise(String contactId) async {
    final uri = Uri.parse("${Environment.baseUrl}?route=apiv2/profile/expertise&user_id=$contactId");
    final response = await HttpClient.client.get(uri);
    handleErrorResponse(response);
    return ExpertiseListEntity.fromRawJson(response.body).expertise;
  }

  Future<ExpertiseEntity> saveExpertise(List<Map<String, String>> expertiseList) async {
    final uri = Uri.parse("${Environment.baseUrl}?route=apiv2/profile/expertise");
    final params = {};
    params["expertise"] = expertiseList;
    final response = await HttpClient.client.put(uri, body: json.encode(params));
    handleErrorResponse(response);
    return expertiseEntityFromJson(response.body);
  }
}
