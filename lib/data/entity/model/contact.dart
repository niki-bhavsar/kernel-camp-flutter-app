import 'dart:convert';
import 'package:kernel_camp/util/intl_util.dart';

Contact contactFromJson(String str) => Contact.fromJson(json.decode(str));

class Contact {
  final String? id;
  final String? tskUserId;
  final String? roleId;
  final String? type;
  final DateTime? hireDate;
  final DateTime? birthDate;
  final String? employeeType;
  final String? gmailId;
  final String? whatsappNumber;
  final String? speciality;
  final String? officeLocation;
  final String? address;
  final String? phone;
  final String? empOtherInterest;
  final String? employeeId;
  final String? emergencyName;
  final String? emergencyRelation;
  final String? emergencyPhone;
  final String? officeName;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? userRole;
  final String? department;
  final String? image;
  final String? authToken;
  final bool? hasTimeoffRequestAccess;

  Contact({
    this.id,
    this.tskUserId,
    this.roleId,
    this.type,
    this.hireDate,
    this.employeeType,
    this.gmailId,
    this.whatsappNumber,
    this.speciality,
    this.officeLocation,
    this.address,
    this.phone,
    this.birthDate,
    this.empOtherInterest,
    this.employeeId,
    this.emergencyName,
    this.emergencyRelation,
    this.emergencyPhone,
    this.officeName,
    this.firstName,
    this.lastName,
    this.email,
    this.userRole,
    this.department,
    this.image,
    this.authToken,
    this.hasTimeoffRequestAccess,
  });

  String fullName() => "$firstName $lastName".trim();

  String designation() {
    return "$userRole | $department";
  }

  bool isAdmin() {
    return userRole == "Admin";
  }

  factory Contact.fromJson(Map<String, dynamic> json) => Contact(
        id: json["id"],
        tskUserId: json["tsk_user_id"],
        roleId: json["role_id"],
        type: json["type"],
        hireDate: IntlUtil.parseDate(json["hire_date"]),
        birthDate: IntlUtil.parseBirthDate(json["birth_date"]),
        employeeType: json["employee_type"],
        gmailId: json["gmailId"],
        whatsappNumber: json["whatsapp_number"],
        speciality: json["speciality"],
        officeLocation: json["office_location"],
        address: json["address"],
        phone: json["phone"],
        empOtherInterest: json["empOtherInterest"],
        employeeId: json["employee_id"],
        emergencyName: json["emergency_name"],
        emergencyRelation: json["emergency_relation"],
        emergencyPhone: json["emergency_phone"],
        officeName: json["officeName"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        email: json["email"],
        userRole: json["user_role"],
        department: json["department"],
        image: json["Image"],
        authToken: json["auth_token"],
        hasTimeoffRequestAccess: json["has_timeoff_request_access"],
      );

  factory Contact.fromHiveJson(Map<dynamic, dynamic> json) => Contact(
        id: json["id"],
        tskUserId: json["tsk_user_id"],
        roleId: json["role_id"],
        type: json["type"],
        hireDate: IntlUtil.parseDate(json["hire_date"]),
        birthDate: IntlUtil.parseBirthDate(json["birth_date"]),
        employeeType: json["employee_type"],
        gmailId: json["gmailId"],
        whatsappNumber: json["whatsapp_number"],
        speciality: json["speciality"],
        officeLocation: json["office_location"],
        address: json["address"],
        phone: json["phone"],
        empOtherInterest: json["empOtherInterest"],
        employeeId: json["employee_id"],
        emergencyName: json["emergency_name"],
        emergencyRelation: json["emergency_relation"],
        emergencyPhone: json["emergency_phone"],
        officeName: json["officeName"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        email: json["email"],
        userRole: json["user_role"],
        department: json["department"],
        image: json["Image"],
        authToken: json["auth_token"],
        hasTimeoffRequestAccess: json["has_timeoff_request_access"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "tsk_user_id": tskUserId,
        "role_id": roleId,
        "type": type,
        "hire_date": hireDate?.toIso8601String(),
        "birth_date": birthDate?.toIso8601String(),
        "employee_type": employeeType,
        "gmailId": gmailId,
        "whatsapp_number": whatsappNumber,
        "speciality": speciality,
        "office_location": officeLocation,
        "address": address,
        "phone": phone,
        "empOtherInterest": empOtherInterest,
        "employee_id": employeeId,
        "emergency_name": emergencyName,
        "emergency_relation": emergencyRelation,
        "emergency_phone": emergencyPhone,
        "officeName": officeName,
        "first_name": firstName,
        "last_name": lastName,
        "email": email,
        "user_role": userRole,
        "department": department,
        "Image": image,
        "auth_token": authToken,
        "has_timeoff_request_access": hasTimeoffRequestAccess,
      };
}
