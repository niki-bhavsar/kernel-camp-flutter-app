import 'package:shared_preferences/shared_preferences.dart';
import 'session_pref.dart';

class SessionPrefImpl implements SessionPref {
  static const String _isLoggedIn = 'session.is_logged_in';
  static const String _authToken = 'session.auth_token';

  static const String _userId = 'session.user_id';
  static const String _userName = 'session.user_name';
  static const String _userImage = 'session.user_image';
  static const String _userDepartment = 'session.user_department';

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

  @override
  String getAuthToken() {
    return prefs.getString(_authToken) ?? "";
  }

  @override
  setAuthToken(String authToken) {
    prefs.setString(_authToken, authToken);
  }

  @override
  setUserId(String id) {
    prefs.setString(_userId, id);
  }

  @override
  String getUserId() {
    return prefs.getString(_userId) ?? "";
  }

  @override
  setUserName(String name) {
    prefs.setString(_userName, name);
  }

  @override
  String getUserName() {
    return prefs.getString(_userName) ?? "";
  }

  @override
  setUserImage(String image) {
    prefs.setString(_userImage, image);
  }

  @override
  String getUserImage() {
    return prefs.getString(_userImage) ?? "";
  }

  @override
  setUserDepartment(String department) {
    prefs.setString(_userDepartment, department);
  }

  @override
  String getUserDepartment() {
    return prefs.getString(_userDepartment) ?? "";
  }
}
