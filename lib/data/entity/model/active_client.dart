import 'dart:convert';

import 'package:kernel_camp/extension/collections_extension.dart';

ActiveClient activeClientFromJson(String str) => ActiveClient.fromJson(json.decode(str));

class ActiveClient {
  final String clientId;
  final String clientName;
  final double loggedHours;

  ActiveClient({
    required this.clientId,
    required this.clientName,
    required this.loggedHours,
  });

  factory ActiveClient.fromJson(Map<String, dynamic> json) => ActiveClient(
        clientId: json["client_id"],
        clientName: json["client_name"],
        loggedHours: json.parseDouble("logged_hours"),
      );
}
