import 'dart:convert';

import 'package:kernel_camp/data/entity/model/time_card.dart';

TimeCardListEntity timeCardListEntityFromJson(String str) =>
    TimeCardListEntity.fromJson(json.decode(str));

class TimeCardListEntity {
  final String? message;
  final int? status;
  final List<TimeCard> timeCardList;

  TimeCardListEntity({
    required this.message,
    required this.status,
    required this.timeCardList,
  });

  factory TimeCardListEntity.fromRawJson(String str) =>
      TimeCardListEntity.fromJson(json.decode(str));

  factory TimeCardListEntity.fromJson(Map<String, dynamic> json) =>
      TimeCardListEntity(
        message: json["message"],
        status: json["status"],
        timeCardList: json["values"]["timeCardData"] == null
            ? []
            : List<TimeCard>.from(json["values"]["timeCardData"]
                .map((x) => TimeCard.fromJson(x))),
      );
}
