import 'dart:convert';

import 'package:kernel_camp/firebase/remote_config.dart';

class Environment {
  static String baseUrl = RemoteConfig.instance.getBaseUrl() ?? "";
  static String authCredential = RemoteConfig.instance.getAuthCredential() ?? "";
  static String privilegeAlbumAccess = RemoteConfig.instance.getPrivilegeAlbumAccess() ?? "";

  static String companyPolicies = RemoteConfig.instance.getCompanyPolicies() ?? "";

  static Map<String, String> getCompanyPolicies() {
    final policies = RemoteConfig.instance.getCompanyPolicies();
    final policyMap = <String, String>{};
    if (policies == null || policies.isEmpty) return policyMap;
    final List<dynamic> jsonArray = jsonDecode(policies);
    for (var obj in jsonArray) {
      policyMap[obj["name"]] = obj["link"];
    }
    return policyMap;
  }
}
