import 'dart:convert';

import 'package:kernel_camp/firebase/remote_config.dart';

class Environment {
  static String baseUrl = RemoteConfig.instance.getBaseUrl() ?? "";
  static String authCredential = RemoteConfig.instance.getAuthCredential() ?? "";
  static String privilegeAlbumAccess = RemoteConfig.instance.getPrivilegeAlbumAccess() ?? "";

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

  static Map<String, String> getKernelBookmarks() {
    final bookmarks = RemoteConfig.instance.getKernelBookmarks();
    final bookmarkMap = <String, String>{};
    if (bookmarks == null || bookmarks.isEmpty) return bookmarkMap;
    final List<dynamic> jsonArray = jsonDecode(bookmarks);
    for (var obj in jsonArray) {
      bookmarkMap[obj["name"]] = obj["link"];
    }
    return bookmarkMap;
  }
}
