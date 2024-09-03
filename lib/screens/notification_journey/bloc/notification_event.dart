sealed class NotificationEvent {}

class FetchNotificationList extends NotificationEvent {
  Map<String, String> filters;
  FetchNotificationList({required this.filters});
}
