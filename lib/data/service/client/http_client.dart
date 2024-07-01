import 'package:http/http.dart' as http;
import 'package:logging/logging.dart';

import '../../../app/env.dart';

final httpClient = HttpClient(http.Client());

class HttpClient extends http.BaseClient {
  final http.Client _inner;

  HttpClient(this._inner);

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    request.headers['Content-Type'] = 'application/x-www-form-urlencoded';
    request.headers['Accept'] = 'application/json';
    request.headers['Authorization'] = "Basic ${Environment.authCredential}";
    Logger.root.info("Request Headers http client: ${request.headers}");
    return _inner.send(request);
  }
}
