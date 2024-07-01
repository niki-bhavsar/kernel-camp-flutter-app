import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:logging/logging.dart';
import '../../../app/env.dart';
import '../../preference/session_pref.dart';

final authClient = AuthClient(http.Client());

class AuthClient extends http.BaseClient {
  final http.Client _inner;

  AuthClient(this._inner);

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    request.headers['Content-Type'] = 'application/x-www-form-urlencoded';
    request.headers['Accept'] = 'application/json';
    request.headers['Authorization'] = "Basic ${Environment.authCredential}";
    final sessionPref = GetIt.instance.get<SessionPref>();
    request.headers['Auth-Token'] = sessionPref.getAuthToken();
    Logger.root.info("Request Headers: ${request.headers}");
    return _inner.send(request);
  }
}
