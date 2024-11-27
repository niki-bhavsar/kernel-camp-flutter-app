import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import 'session_pref.dart';

class SessionPrefImpl implements SessionPref {
  static const String _isLoggedIn = 'session.is_logged_in';
  static const String _authToken = 'session.auth_token';

  static const String _userId = 'session.user_id';
  static const String _userAge = 'session.user_age';
  static const String _userName = 'session.user_name';
  static const String _userImage = 'session.user_image';
  static const String _userDepartment = 'session.user_department';
  static const String _userRole = 'session.user_role';

  static const String _deviceId = 'app.device_id';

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
    prefs.remove(_userId);
    prefs.remove(_userRole);
    prefs.remove(_userName);
    prefs.remove(_userImage);
    prefs.remove(_userDepartment);
    prefs.remove(_userRole);
    prefs.remove(_userAge);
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
  setUserAge(int age) {
    prefs.setInt(_userAge, age);
  }

  @override
  int getUserAge() {
    return prefs.getInt(_userAge) ?? 0;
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

  @override
  setUserRole(String role) {
    prefs.setString(_userRole, role);
  }

  @override
  String getUserRole() {
    return prefs.getString(_userRole) ?? "";
  }

  @override
  String getDeviceId() {
    return prefs.getString(_deviceId) ?? const Uuid().v4();
  }

  @override
  setDeviceId(String id) {
    prefs.setString(_deviceId, id);
  }

  @override
  bool isManager() {
    final role = getUserRole();
    return role == "Admin" || role == "Staff Engineer" || kDebugMode;
  }

  @override
  bool isAdmin() {
    return getUserRole() == "Admin" || kDebugMode;
  }
}
