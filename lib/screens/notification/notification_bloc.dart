import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/notification.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/notification_repository.dart';

import 'state/notification_state.dart';

class NotificationBloc extends Cubit<NotificationState> {
  final NotificationRepository notificationRepository;
  final ContactRepository contactRepository;

  NotificationBloc({
    required this.contactRepository,
    required this.notificationRepository,
  }) : super(NotificationInitialState());

  fetchNotifications() async {
    emit(NotificationLoadingState());
    List<Notification> notifications = await notificationRepository.getNotifications();
    final contactMap = contactRepository.getCacheContactsMap();
    final newList = notifications.map((item) {
      item.icon = contactMap[item.data["user_id"]]?.image;
      return item;
    }).toList();
    emit(NotificationResultState(list: newList));
  }

  deleteNotification() async {
    emit(NotificationLoadingState());
    await notificationRepository.deleteNotificationList();
    emit(NotificationResultState(list: []));
  }
}
