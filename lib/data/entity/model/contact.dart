import 'dart:convert';

import 'package:kernel_camp/util/intl_util.dart';

Contact contactFromJson(String str) => Contact.fromJson(json.decode(str));

class Contact {
  final String? id;
  final String? tskUserId;
  final String? roleId;
  final String? status;
  final String? type;
  final DateTime? hireDate;
  final DateTime? birthDate;
  final String? employeeType;
  final String? gmailId;
  final String? skypeId;
  final String? whatsappNumber;
  final String? speciality;
  final String? officeLocation;
  final String? address;
  final String? activationCode;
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
  final DateTime? expertiseLastUpdate;
  final String? authToken;
  final bool? hasTimeoffRequestAccess;

  Contact({
    this.id,
    this.tskUserId,
    this.roleId,
    this.status,
    this.type,
    this.hireDate,
    this.employeeType,
    this.gmailId,
    this.skypeId,
    this.whatsappNumber,
    this.speciality,
    this.officeLocation,
    this.address,
    this.activationCode,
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
    this.expertiseLastUpdate,
    this.authToken,
    this.hasTimeoffRequestAccess,
  });

  String fullName() => "$firstName $lastName".trim();

  String designation() {
    return "$userRole | $department";
  }

  factory Contact.fromJson(Map<String, dynamic> json) => Contact(
        id: json["id"],
        tskUserId: json["tsk_user_id"],
        roleId: json["role_id"],
        status: json["status"],
        type: json["type"],
        hireDate: IntlUtil.parseWorkAnniversary(json["hire_date"]),
        birthDate: IntlUtil.parseBirthDate(json["birth_date"]),
        employeeType: json["employee_type"],
        gmailId: json["gmailId"],
        skypeId: json["skypeId"],
        whatsappNumber: json["whatsapp_number"],
        speciality: json["speciality"],
        officeLocation: json["office_location"],
        address: json["address"],
        activationCode: json["activation_code"],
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
        //    expertiseLastUpdate: json["expertise_last_update"] == null ? null : DateTime.parse(json["expertise_last_update"]),
        authToken: json["auth_token"],
        hasTimeoffRequestAccess: json["has_timeoff_request_access"],
      );
}
