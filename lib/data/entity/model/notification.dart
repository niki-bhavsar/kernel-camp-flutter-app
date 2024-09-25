class Notification {
  final String title;
  final String message;
  final DateTime createAt;
  final Map<String, dynamic> data;
  String? icon;

  Notification({
    required this.title,
    required this.message,
    required this.createAt,
    required this.data,
  });

  factory Notification.fromJson(Map<String, dynamic> json) => Notification(
        title: json["title"],
        message: json["message"],
        createAt: json["created_at"].toDate(),
        data: json["data"],
      );
}
