import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:kernel_camp/data/entity/login_entity.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/util/device_info.dart';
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

    // PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String versionName = ""; //packageInfo.version;
    String versionCode = ""; //packageInfo.buildNumber;

    // todo: set fcm_token once firebase is integrated
    params["fcm_token"] = await FirebaseMessaging.instance.getToken() ?? "";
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
