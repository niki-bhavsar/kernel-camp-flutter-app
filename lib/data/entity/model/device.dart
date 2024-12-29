import 'dart:convert';

import 'package:kernel_camp/extension/collections_extension.dart';

Device deviceFromJson(String str) => Device.fromJson(json.decode(str));

class Device {
  final String? appVersion;
  final String? authToken;
  final DateTime createdOn;
  final String? deviceHardware;
  final String? deviceId;
  final String? deviceSoftware;
  final String? devMode;
  final String? devPlatform;
  final String? devPlatformType;
  final String? fcmToken;
  final String? isDeleted;
  final DateTime? lastAccessTime;
  final String? timezoneOffset;
  final DateTime updatedOn;
  final String? id;
  final String? userId;

  Device({
    this.appVersion,
    this.authToken,
    required this.createdOn,
    this.deviceHardware,
    this.deviceId,
    this.deviceSoftware,
    this.devMode,
    this.devPlatform,
    this.devPlatformType,
    this.fcmToken,
    this.isDeleted,
    this.lastAccessTime,
    this.timezoneOffset,
    required this.updatedOn,
    this.id,
    this.userId,
  });

  factory Device.fromJson(Map<String, dynamic> json) => Device(
        appVersion: json["app_version"],
        authToken: json["auth_token"],
        deviceHardware: json["device_hardware"],
        deviceId: json["device_id"],
        deviceSoftware: json["device_software"],
        devMode: json["dev_mode"],
        devPlatform: json["dev_platform"],
        devPlatformType: json["dev_platform_type"],
        fcmToken: json["fcm_token"],
        isDeleted: json["is_deleted"],
        createdOn: json.parseDateTime("created_on")!,
        updatedOn: json.parseDateTime("updated_on")!,
        lastAccessTime: json.parseDateTime("last_access_time")?.toLocal() ?? DateTime.now(),
        timezoneOffset: json["timezone_offset"],
        id: json["user_device_info_id"],
        userId: json["user_id"],
      );
}
