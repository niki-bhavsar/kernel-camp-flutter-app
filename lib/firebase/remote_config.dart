import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';

class RemoteConfig {
  final _firebaseRemoteConfig = FirebaseRemoteConfig.instance;

  static RemoteConfig? _instance;

  RemoteConfig._();

  static RemoteConfig get instance => _instance ??= RemoteConfig._();

  fetchAndStoreRemoteConfigValues() async {
    // Set default values
    await _firebaseRemoteConfig.setDefaults({
      'api_base_url': 'https://kerneltracker.kernelequity.com/index.php/',
      'auth_credential': 'a2VybmVsdHJhY2tlcjprZXJuZWx0cmFja2VyQDA4MTY=',
    });

    // Fetch and activate the remote config values
    try {
      var configSettings = RemoteConfigSettings(
        fetchTimeout: const Duration(minutes: 1),
        minimumFetchInterval: const Duration(hours: 1),
      );
      if (kDebugMode) {
        configSettings = RemoteConfigSettings(
          fetchTimeout: const Duration(minutes: 1),
          minimumFetchInterval: const Duration(minutes: 5),
        );
      }
      await _firebaseRemoteConfig.setConfigSettings(configSettings);
      await _firebaseRemoteConfig.fetchAndActivate();
    } catch (e) {
      if (kDebugMode) {
        print("Failed to fetch remote config");
      }
    }
  }

  String? getBaseUrl() => _firebaseRemoteConfig.getString('api_base_url');

  String? getAuthCredential() => _firebaseRemoteConfig.getString('auth_credential');

  String? getPrivilegeAlbumAccess() => _firebaseRemoteConfig.getString('manage_album_access');
}
