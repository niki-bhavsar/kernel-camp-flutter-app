
import 'package:http/http.dart' as http;

import 'auth_client.dart';

class HttpClient {

  static final client = AuthClient(http.Client());

  // Set default configs
  static setup() {
  }

}
