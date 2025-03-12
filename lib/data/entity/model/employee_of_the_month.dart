class EmployeeOfTheMonth {
  final String? employeeId;
  final String? message;
  final DateTime? createAt;
  final DateTime? eomAT;
  String? certificateLink;
  String? icon;
  String? employeeName;
  String? userRole;
  String? department;

  EmployeeOfTheMonth({
    required this.employeeId,
    required this.message,
    required this.createAt,
    required this.eomAT,
    required this.certificateLink,
  });

  factory EmployeeOfTheMonth.fromJson(Map<String, dynamic> json) => EmployeeOfTheMonth(
        employeeId: json["employee_id"],
        message: json["message"],
        createAt: json["created_at"].toDate(),
        eomAT: json["employee_of_the_month"].toDate(),
        certificateLink: json["certificate_link"],
      );
}
