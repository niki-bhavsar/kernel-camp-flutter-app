import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:kernel_camp/app/env.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:logging/logging.dart';

class AuthClient extends http.BaseClient {
  final http.Client _inner;

  AuthClient(this._inner);

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    request.headers['Authorization'] = "Basic ${Environment.authCredential}";
    Logger.root.info("Authorization: ${request.headers['Authorization']}");
    final sessionPref = GetIt.instance.get<SessionPref>();
    request.headers['Auth-Token'] = sessionPref.getAuthToken();
    Logger.root.info("Auth-Token: ${request.headers['Auth-Token']}");
    return _inner.send(request);
  }
}
