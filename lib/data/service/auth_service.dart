import 'package:flutter/foundation.dart';
import 'package:kernel_camp/data/entity/login_entity.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/firebase/messaging.dart';
import 'package:kernel_camp/util/device_info.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../app/env.dart';
import 'base_service.dart';

class AuthService extends BaseService {
  Future<CallResult<LoginEntity>> login(
    String email,
    String password,
  ) async {
    final params = await getDeviceInfo();
    params["username"] = email;
    params["password"] = password;

    final uri = Uri.parse("${Environment.baseUrl}?route=apiv2/auth/login");
    return safePostApiCall<LoginEntity>(
      uri: uri,
      jsonParser: loginEntityFromJson,
      params: params,
      requiredLogin: false,
    );
  }

  Future<Map<String, String>> getDeviceInfo() async {
    Map<String, String> params = {};

    String versionName = "1.0.0";
    if (!kIsWeb) {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      versionName = packageInfo.version;
    }

    params["fcm_token"] = await messaging.getToken() ?? "";
    params["device_id"] = await DeviceInfo.getId();

    params["device_hardware"] = await DeviceInfo.getHardwareInfo();
    params["device_software"] = await DeviceInfo.getSoftwareInfo();

    params["app_version"] = versionName;
    params["dev_mode"] = 'false';
    params["dev_platform_type"] = "flutter";
    params["dev_platform"] = DeviceInfo.getPlatform();

    final offset = DateTime.now().timeZoneOffset.inMilliseconds;
    params["timezone_offset"] = offset.toString();

    return params;
  }
}
