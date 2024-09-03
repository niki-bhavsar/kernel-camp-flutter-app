import 'dart:convert';

WorkFlow workFlowFromJson(String str) => WorkFlow.fromJson(json.decode(str));

class WorkFlow {
  final String? details;
  final String? status;
  final String? userId;
  final String? userImage;
  final String? userName;

  WorkFlow({
    this.details,
    this.status,
    this.userId,
    this.userImage,
    this.userName,
  });

  factory WorkFlow.fromJson(Map<String, dynamic> json) => WorkFlow(
        details: json["details"],
        status: json["status"],
        userId: json["user_id"],
        userImage: json["user_image"],
        userName: json["user_name"],
      );
}
