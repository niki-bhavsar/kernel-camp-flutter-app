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
