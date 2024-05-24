import 'dart:convert';

import 'package:kernel_camp/data/entity/model/time_card.dart';

TimeCardEntity timeCardEntityFromJson(String str) =>
    TimeCardEntity.fromJson(json.decode(str));

class TimeCardEntity {
  final String? message;
  final int? status;
  final TimeCard timeCardData;

  TimeCardEntity({
    required this.message,
    required this.status,
    required this.timeCardData,
  });

  factory TimeCardEntity.fromRawJson(String str) =>
      TimeCardEntity.fromJson(json.decode(str));

  factory TimeCardEntity.fromJson(Map<String, dynamic> json) =>
      TimeCardEntity(
        message: json["message"],
        status: json["status"],
        timeCardData: TimeCard.fromJson(json["values"]["timeCardData"]),
      );
}
