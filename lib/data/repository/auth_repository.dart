import 'package:http/http.dart';
import 'package:kernel_camp/data/entity/model/call_result.dart';
import 'package:kernel_camp/data/exception/http_exception.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/auth_service.dart';

abstract interface class AuthRepository {
  Future<CallResult> login(String email, String password);
}

base class AuthRepositoryImpl implements AuthRepository {
  final AuthService authService;
  final SessionPref sessionPref;

  AuthRepositoryImpl(this.authService, this.sessionPref);

  @override
  Future<CallResult> login(String email, String password) async {
    try {
      final response = await authService.login(email, password);
      sessionPref.setLoggedIn(true);
      return Success(response);
    } on HttpException catch (ex) {
      return Failure(ex.cause);
    } on ClientException catch (ex) {
      return Failure(ex.message);
    }
  }

}
