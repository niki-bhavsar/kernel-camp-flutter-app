abstract interface class SessionPref {
  setLoggedIn(bool loggedIn);

  bool isLoggedIn();

  setAuthToken(String authToken);

  String getAuthToken();

  setUserId(String id);

  String getUserId();

  setUserAge(int age);

  int getUserAge();

  setUserName(String name);

  String getUserName();

  setUserImage(String image);

  String getUserImage();

  setUserDepartment(String designation);

  String getUserDepartment();

  setUserRole(String role);

  String getUserRole();

  setDeviceId(String id);

  String getDeviceId();

  bool isManager();

  bool isAdmin();

  clear();
}
