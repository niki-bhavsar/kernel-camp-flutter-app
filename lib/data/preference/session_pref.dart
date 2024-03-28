import 'package:shared_preferences/shared_preferences.dart';

abstract interface class SessionPref {
  setLoggedIn(bool loggedIn);

  bool isLoggedIn();

  clear();
}

class SessionPrefImpl implements SessionPref {
  static const String _isLoggedIn = 'session.is_logged_in';

  final SharedPreferences prefs;

  SessionPrefImpl(this.prefs);

  @override
  setLoggedIn(bool loggedIn) {
    prefs.setBool(_isLoggedIn, loggedIn);
  }

  @override
  bool isLoggedIn() {
    return prefs.getBool(_isLoggedIn) ?? false;
  }

  @override
  clear() {
    prefs.remove(_isLoggedIn);
  }
}
