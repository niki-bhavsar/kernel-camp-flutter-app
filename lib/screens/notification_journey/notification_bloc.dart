import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/notification.dart';
import 'package:kernel_camp/data/repository/notification_repository.dart';
import 'package:kernel_camp/screens/notification_journey/bloc/notification_event.dart';
import 'package:kernel_camp/screens/notification_journey/bloc/notification_state.dart';
import '../employee_journey/employee_local_data.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final NotificationRepository notificationRepository;
  List<Notification> notifications = [];

  NotificationBloc({required this.notificationRepository}) : super(NotificationInitialState()) {
    on<FetchNotificationList>(_handleNotificationListEvent);
    on<DeleteNotificationList>(_handleDeleteNotificationEvent);
  }

  _handleNotificationListEvent(
    FetchNotificationList event,
    Emitter<NotificationState> emit,
  ) async {
    emit(NotificationLoadingState());

    List<Notification> tempNotifications = await notificationRepository.getNotifications();

    final localData = EmployeeLocalData.getEmployeeData();
    for (Notification notification in tempNotifications) {
      final emp =
          localData.firstWhere((contact) => contact.employeeId == notification.data["user_id"]);
      notification.image = emp.image ?? "";
      notifications.add(notification);
    }
    emit(NotificationResultState());
  }

  void _handleDeleteNotificationEvent(
    DeleteNotificationList event,
    Emitter<NotificationState> emit,
  ) async {
    emit(NotificationLoadingState());
    await notificationRepository.deleteNotificationList();
    notifications = [];
    emit(NotificationResultState());
  }
}

class Dynamic {}
