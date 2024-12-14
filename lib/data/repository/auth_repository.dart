import 'package:kernel_camp/data/entity/login_entity.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/auth_service.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/util/intl_util.dart';

abstract interface class AuthRepository {
  bool isLoggedIn();

  Future<CallResult<LoginEntity>> login({required String email, required String password});
}

base class AuthRepositoryImpl implements AuthRepository {
  final AuthService authService;
  final SessionPref sessionPref;

  AuthRepositoryImpl({
    required this.authService,
    required this.sessionPref,
  });

  @override
  Future<CallResult<LoginEntity>> login({
    required String email,
    required String password,
  }) async {
    CallResult<LoginEntity> response = await authService.login(email, password);
    if (response is Success<LoginEntity>) {
      final contact = response.data.contact;
      if (contact != null) {
        sessionPref.setLoggedIn(true);
        sessionPref.setAuthToken(contact.authToken ?? "");
        sessionPref.setUserId(contact.id ?? "");
        sessionPref.setUserRole(contact.userRole ?? "");
        sessionPref.setUserName(contact.fullName());
        sessionPref.setUserImage(contact.image ?? "");
        sessionPref.setUserRole(contact.userRole ?? "");
        sessionPref.setUserDepartment(contact.department ?? "");
        sessionPref.setUserAge(IntlUtil.getAge(contact.birthDate) ?? 0);
      }
    }
    return response;
  }

  @override
  bool isLoggedIn() {
    return sessionPref.isLoggedIn();
  }
}
