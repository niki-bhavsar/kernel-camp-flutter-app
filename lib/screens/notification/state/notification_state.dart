import 'package:kernel_camp/data/entity/model/notification.dart';

class NotificationState {}

class NotificationInitialState extends NotificationState {}

class NotificationLoadingState extends NotificationState {}

class NotificationResultState extends NotificationState {
  final List<Notification> list;

  NotificationResultState({
    required this.list,
  });
}

class NotificationErrorState extends NotificationState {
  final String error;
  final bool isAuthError;

  NotificationErrorState({
    required this.error,
    required this.isAuthError,
  });
}
