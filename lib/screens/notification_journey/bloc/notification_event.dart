sealed class NotificationEvent {}

class FetchNotificationList extends NotificationEvent {
  FetchNotificationList();
}

class DeleteNotificationList extends NotificationEvent {}
