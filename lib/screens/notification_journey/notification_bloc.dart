import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/notification.dart';
import 'package:kernel_camp/data/repository/notification_repository.dart';
import 'package:kernel_camp/screens/notification_journey/bloc/notification_event.dart';
import 'package:kernel_camp/screens/notification_journey/bloc/notification_state.dart';

import '../employee_journey/employee_local_data.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final NotificationRepository notificationRepository;

  NotificationBloc({required this.notificationRepository}) : super(NotificationInitialState()) {
    on<FetchNotificationEvent>(_handleNotificationListEvent);
    on<DeleteNotificationEvent>(_handleDeleteNotificationEvent);
  }

  _handleNotificationListEvent(
    FetchNotificationEvent event,
    Emitter<NotificationState> emit,
  ) async {
    emit(NotificationLoadingState());

    List<Notification> notifications = await notificationRepository.getNotifications();
    final employeeMap = EmployeeLocalData.getEmployeeMap();
    final newList = notifications.map((item) {
      item.icon = employeeMap[item.data["user_id"]]?.image;
      return item;
    }).toList();
    emit(NotificationResultState(list: newList));
  }

  void _handleDeleteNotificationEvent(
    DeleteNotificationEvent event,
    Emitter<NotificationState> emit,
  ) async {
    emit(NotificationLoadingState());
    await notificationRepository.deleteNotificationList();
    emit(NotificationResultState(list: []));
  }
}

class Dynamic {}
