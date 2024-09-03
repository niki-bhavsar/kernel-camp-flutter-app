import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:kernel_camp/firebase/remote_config.dart';

class Environment {
  static String env = dotenv.env['env'] ?? "";
  static String baseUrl = RemoteConfig.instance.getBaseUrl() ?? "";
  static String authCredential = RemoteConfig.instance.getAuthCredential() ?? "";
}
