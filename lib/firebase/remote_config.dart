import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';

class RemoteConfig {
  final _remoteConfig = FirebaseRemoteConfig.instance;

  static RemoteConfig? _instance;

  RemoteConfig._();

  static RemoteConfig get instance => _instance ??= RemoteConfig._();

  fetchAndStoreRemoteConfigValues() async {
    try {
      final configSettings = RemoteConfigSettings(
        fetchTimeout: const Duration(minutes: 1),
        minimumFetchInterval: const Duration(minutes: 5, hours: kDebugMode ? 0 : 1),
      );
      await _remoteConfig.setConfigSettings(configSettings);

      // Set default values
      await _remoteConfig.setDefaults(getDefaultParameters());

      // Fetch and activate
      await _remoteConfig.fetchAndActivate();
      if (kDebugMode) {
        print("remote config fetch status: ${_remoteConfig.lastFetchStatus}");
        print("baseUrl: ${getBaseUrl()}");
      }
    } on Exception catch (e) {
      if (kDebugMode) {
        print('Unknown exception: $e');
      }
    } catch (e) {
      if (kDebugMode) {
        print("Failed to fetch remote config: $e");
      }
    }
  }

  fetchAndActivate() async {
    return _remoteConfig.fetchAndActivate();
  }

  Map<String, dynamic> getDefaultParameters() => <String, dynamic>{
        'api_base_url': 'https://kerneltracker.kernelequity.com/index.php/',
      };

  String? getBaseUrl() => _remoteConfig.getString('api_base_url');

  String? getAuthCredential() => _remoteConfig.getString('auth_credential');

  String? getPrivilegeAlbumAccess() => _remoteConfig.getString('manage_album_access');

  String? getCompanyPolicies() => _remoteConfig.getString('company_policies');

  String? getKernelBookmarks() => _remoteConfig.getString('kernel_bookmarks');
}
