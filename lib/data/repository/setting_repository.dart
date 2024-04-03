import 'package:kernel_camp/data/preference/session_pref.dart';

abstract interface class SettingRepository {
  Future<bool> logout();
}

base class SettingRepositoryImpl implements SettingRepository {
  final SessionPref sessionPref;

  SettingRepositoryImpl(this.sessionPref);

  @override
  Future<bool> logout() async {
    sessionPref.setLoggedIn(false);
    return true;
  }
}
