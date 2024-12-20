import 'dart:convert';

import 'package:kernel_camp/util/intl_util.dart';

WorkFlow workFlowFromJson(String str) => WorkFlow.fromJson(json.decode(str));

class WorkFlow {
  final String? details;
  final String? status;
  final String? userId;
  final String? userImage;
  final String? userName;
  final DateTime? createdOn;
  final DateTime? updatedOn;

  WorkFlow({
    this.details,
    this.status,
    this.userId,
    this.userImage,
    this.userName,
    this.createdOn,
    this.updatedOn,
  });

  factory WorkFlow.fromJson(Map<String, dynamic> json) => WorkFlow(
        details: json["details"],
        status: json["status"],
        userId: json["user_id"],
        userImage: json["user_image"],
        userName: json["user_name"],
        createdOn: IntlUtil.parseWorkAnniversary(json["created_on"]) as DateTime,
        updatedOn: IntlUtil.parseWorkAnniversary(json["updated_on"]) as DateTime,
      );
}
