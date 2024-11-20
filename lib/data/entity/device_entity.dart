import 'dart:convert';

import 'package:kernel_camp/data/entity/model/device.dart';

DeviceEntity holidayEntityFromJson(String str) => DeviceEntity.fromJson(json.decode(str));

class DeviceEntity {
  final String? message;
  final int? status;
  final String? method;
  final Device device;

  DeviceEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.device,
  });

  factory DeviceEntity.fromRawJson(String str) => DeviceEntity.fromJson(json.decode(str));

  factory DeviceEntity.fromJson(Map<String, dynamic> json) => DeviceEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        device: Device.fromJson(json["values"]),
      );
}
