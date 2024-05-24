import 'package:http/http.dart';
import 'package:kernel_camp/data/entity/login_entity.dart';
import 'package:kernel_camp/data/entity/model/call_result.dart';
import 'package:kernel_camp/data/exception/http_exception.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/auth_service.dart';

abstract interface class AuthRepository {
  Future<CallResult<LoginEntity>> login(String email, String password);
}

base class AuthRepositoryImpl implements AuthRepository {
  final AuthService authService;
  final SessionPref sessionPref;

  AuthRepositoryImpl(this.authService, this.sessionPref);

  @override
  Future<CallResult<LoginEntity>> login(String email, String password) async {
    try {
      final response = await authService.login(email, password);
      final contact = response.contact;
      if (contact != null) {
        sessionPref.setLoggedIn(true);
        sessionPref.setAuthToken(contact.authToken ?? "");
        sessionPref.setUserId(contact.id ?? "");
        sessionPref.setUserName(contact.fullName());
        sessionPref.setUserImage(contact.image ?? "");
        sessionPref.setUserDepartment(contact.department ?? "");
      }
      return Success(response);
    } on HttpException catch (ex) {
      return Failure(ex.cause);
    } on ClientException catch (ex) {
      return Failure(ex.message);
    }
  }
}
