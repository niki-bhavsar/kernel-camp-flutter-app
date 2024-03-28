import 'package:kernel_camp/app/env.dart';
import 'package:kernel_camp/data/client/http_client.dart';
import 'package:kernel_camp/data/entity/login_entity.dart';
import 'package:kernel_camp/util/device_info.dart';

import 'base_service.dart';

class AuthService extends BaseService {

  Future<LoginEntity> login(String email, String password) async {
    final uri = Uri.parse("${Environment.baseUrl}?route=apiv2/auth/login");

    final params = await getDeviceInfo();
    params["username"] = email;
    params["password"] = password;

    final response = await HttpClient.client.post(uri, body: params);
    handleErrorResponse(response);
    return loginEntityFromJson(response.body);
  }

  Future<Map<String, String>> getDeviceInfo() async {
    Map<String, String> params = {};

    // PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String versionName = ""; //packageInfo.version;
    String versionCode = ""; //packageInfo.buildNumber;

    // todo: set fcm_token once firebase is integrated
    params["fcm_token"] = "";
    // todo: set device_id once shared-pref is integrated
    params["device_id"] = "1";

    params["device_hardware"] = await DeviceInfo.getHardwareInfo();
    params["device_software"] = await DeviceInfo.getSoftwareInfo();

    params["app_version"] = "$versionName+$versionCode";
    params["dev_mode"] = 'false';
    params["dev_platform_type"] = "flutter";
    params["dev_platform"] = DeviceInfo.getPlatform();

    final offset = DateTime.now().timeZoneOffset.inMilliseconds;
    params["timezone_offset"] = offset.toString();

    return params;
  }
}
