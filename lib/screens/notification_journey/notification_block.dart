import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/repository/notification_repository.dart';
import 'package:kernel_camp/screens/notification_journey/bloc/notification_event.dart';
import 'package:kernel_camp/screens/notification_journey/bloc/notification_state.dart';

class NotificationBlock extends Bloc<NotificationEvent, NotificationState> {
  final NotificationRepository notificationRepository;
  List<Map<String, dynamic>> timeCards = [];

  NotificationBlock({required this.notificationRepository})
      : super(NotificationInitialState()) {
    on<FetchNotificationList>(_handleNotificationListEvent);
    on<DeleteNotificationList>(_handleDeleteNotificationEvent);
  }

  _handleNotificationListEvent(
    FetchNotificationList event,
    Emitter<NotificationState> emit,
  ) async {
    emit(NotificationLoadingState());

    final snapshot = await notificationRepository.getNotificationData();
     List<Map<String, dynamic>> notifications = snapshot.docs
            .map((doc) => doc.data() as Map<String, dynamic>)
            .toList();
    if(notifications.isEmpty){
        timeCards = [];
        emit(NotificationResultState());
    }
    else{
      timeCards = notifications;
      emit(NotificationResultState());
    }
  }

  void _handleDeleteNotificationEvent(
    DeleteNotificationList event,
    Emitter<NotificationState> emit,
  ) async {
    emit(NotificationLoadingState());
    final result = await notificationRepository.deleteNotificationList();
    if(result){
        timeCards = [];
        emit(NotificationResultState());
    }
    else{
      emit(NotificationResultState());
    }
  }
}
