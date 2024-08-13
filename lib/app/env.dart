import 'package:flutter_dotenv/flutter_dotenv.dart';

class Environment {
  static String env = dotenv.env['env'] ?? "";
  static String baseUrl = dotenv.env['baseUrl'] ?? "";
  static String authCredential = dotenv.env['authCredential'] ?? "";
}
