import 'dart:convert';

import 'package:kernel_camp/util/intl_util.dart';

Holiday holidayFromJson(String str) => Holiday.fromJson(json.decode(str));

class Holiday {
  final String? id;
  final String? title;
  final DateTime holidayDate;
  final String? officeId;
  final String? officeName;
  final String? officeCity;
  final String? holidayType;
  final String? name;
  final String? outlookEventId;

  Holiday(
      {this.id,
      this.title,
      required this.holidayDate,
      this.officeId,
      this.officeName,
      this.officeCity,
      this.holidayType,
      this.name,
      this.outlookEventId});

  factory Holiday.fromJson(Map<String, dynamic> json) => Holiday(
        id: json["id"],
        title: json["title"],
        holidayDate: IntlUtil.parseBirthDate(json["holiday_date"]) as DateTime,
        officeId: json["office_id"],
        officeName: json["office_name"],
        officeCity: json["office_city"],
        holidayType: json["holiday_type"],
        name: json["name"],
        outlookEventId: json["outlook_event_id"],
      );
}
