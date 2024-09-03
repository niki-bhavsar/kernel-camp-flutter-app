import 'dart:convert';

import 'package:kernel_camp/data/entity/model/norification.dart';

NotificationListEntity notificationListEntityFromJson(String str) =>
    NotificationListEntity.fromJson(json.decode(str));

class NotificationListEntity {
  final String? message;
  final int? status;
  final List<NotificationCard> timeCardList;

  NotificationListEntity({
    required this.message,
    required this.status,
    required this.timeCardList,
  });

  factory NotificationListEntity.fromRawJson(String str) =>
      NotificationListEntity.fromJson(json.decode(str));

  factory NotificationListEntity.fromJson(Map<String, dynamic> json) =>
      NotificationListEntity(
        message: json["message"],
        status: json["status"],
        timeCardList: json["values"]["timeCardData"] == null
            ? []
            : List<NotificationCard>.from(json["values"]["timeCardData"]
                .map((x) => NotificationCard.fromJson(x))),
      );
}
