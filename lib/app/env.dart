import 'package:kernel_camp/firebase/remote_config.dart';

class Environment {
  static String baseUrl = RemoteConfig.instance.getBaseUrl() ?? "";
  static String authCredential = RemoteConfig.instance.getAuthCredential() ?? "";
  static String privilegeAlbumAccess = RemoteConfig.instance.getPrivilegeAlbumAccess() ?? "";
  static String companyPolicyUrl = RemoteConfig.instance.getCompanyPoliciesUrl() ?? "";
}
