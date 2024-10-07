import 'dart:convert';

import 'model/device.dart';

DeviceListEntity deviceListEntityFromJson(String str) =>
    DeviceListEntity.fromJson(json.decode(str));

class DeviceListEntity {
  final String? message;
  final int? status;
  final String? method;
  final List<Device> deviceList;

  DeviceListEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.deviceList,
  });

  factory DeviceListEntity.fromRawJson(String str) => DeviceListEntity.fromJson(json.decode(str));

  factory DeviceListEntity.fromJson(Map<String, dynamic> json) => DeviceListEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        deviceList: json["values"] == null
            ? []
            : List<Device>.from(json["values"].map((x) => Device.fromJson(x))),
      );
}
