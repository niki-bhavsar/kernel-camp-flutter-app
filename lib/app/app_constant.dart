class AppConstant {
  static const String aboutKernelCampUrl = "https://www.kernelequity.com/";
  static const String privacyPolicyUrl = "https://kerneltracker.kernelequity.com/";

  static const Map<String, String> leaveTypeString2 = {
    "CL" : "Casual Leave",
    "SL" : "Sick Leave",
    "PL" : "Paid Leave"
  };

  String leaveTypeString(){
    String leaveType = "CL";
    if(leaveType == "CL"){
      leaveType = "Casual Leave";
    } else if(leaveType == "SL"){
      leaveType = "Sick Leave";
    } else if(leaveType == "PL"){
      leaveType = "Paid Leave";
    }
    return leaveType;
  }

}
