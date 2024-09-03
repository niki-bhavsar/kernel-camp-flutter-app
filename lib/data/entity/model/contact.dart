import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:kernel_camp/util/intl_util.dart';
part 'contact.g.dart';

Contact contactFromJson(String str) => Contact.fromJson(json.decode(str));

@HiveType(typeId: 0)
class Contact extends HiveObject {
  @HiveField(0)
  final String? id;
  @HiveField(1)
  final String? tskUserId;
  @HiveField(2)
  final String? roleId;
  @HiveField(3)
  final String? status;
  @HiveField(4)
  final String? type;
  @HiveField(5)
  final DateTime? hireDate;
  @HiveField(6)
  final DateTime? birthDate;
  @HiveField(7)
  final String? employeeType;
  @HiveField(8)
  final String? gmailId;
  @HiveField(9)
  final String? skypeId;
  @HiveField(10)
  final String? whatsappNumber;
  @HiveField(11)
  final String? speciality;
  @HiveField(12)
  final String? officeLocation;
  @HiveField(13)
  final String? address;
  @HiveField(14)
  final String? activationCode;
  @HiveField(15)
  final String? phone;
  @HiveField(16)
  final String? empOtherInterest;
  @HiveField(17)
  final String? employeeId;
  @HiveField(18)
  final String? emergencyName;
  @HiveField(19)
  final String? emergencyRelation;
  @HiveField(20)
  final String? emergencyPhone;
  @HiveField(21)
  final String? officeName;
  @HiveField(22)
  final String? firstName;
  @HiveField(23)
  final String? lastName;
  @HiveField(24)
  final String? email;
  @HiveField(25)
  final String? userRole;
  @HiveField(26)
  final String? department;
  @HiveField(27)
  final String? image;
  @HiveField(28)
  final DateTime? expertiseLastUpdate;
  @HiveField(29)
  final String? authToken;
  @HiveField(30)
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
