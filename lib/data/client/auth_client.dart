
import 'package:http/http.dart' as http;
import 'package:kernel_camp/app/env.dart';

class AuthClient extends http.BaseClient {
  final http.Client _inner;

  AuthClient(this._inner);

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    request.headers['Authorization'] = "Basic ${Environment.authCredential}";
    return _inner.send(request);
  }
}