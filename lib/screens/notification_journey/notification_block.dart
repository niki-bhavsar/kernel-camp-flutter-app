import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/norification.dart';
import 'package:kernel_camp/data/entity/model/project.dart';
import 'package:kernel_camp/data/entity/notification_card_list_entity.dart';
import 'package:kernel_camp/data/repository/notification_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/screens/notification_journey/bloc/notification_event.dart';
import 'package:kernel_camp/screens/notification_journey/bloc/notification_state.dart';

import 'package:kernel_camp/util/intl_util.dart';

class NotificationBlock extends Bloc<NotificationEvent, NotificationState> {
  final NotificationRepository notificationRepository;
  List<Project> projects = [];
  Map<String, List<NotificationCard>> timeCards = {};

  NotificationBlock({required this.notificationRepository})
      : super(NotificationInitialState()) {
    on<FetchNotificationList>(_handleNotificationListEvent);
  }

  _handleNotificationListEvent(
    FetchNotificationList event,
    Emitter<NotificationState> emit,
  ) async {
    emit(NotificationLoadingState());

    final filters = event.filters;

    final result = await notificationRepository.getNotificationData(
      filters["start_date"] ?? "",
      filters["end_date"] ?? "",
      filters["project_id"] ?? "",
    );

    if (result is Failure<NotificationListEntity>) {
      final error = NotificationErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<NotificationListEntity>) {
      final data = <String, List<NotificationCard>>{};
      for (final timeCard in result.data.timeCardList) {
        final date =
            IntlUtil.timetrackerFormat(timeCard.taskDate); //timeCard.taskDate;
        var list = data[date ?? ""];
        if (list == null) {
          list = <NotificationCard>[];
          data[date ?? ""] = list;
        }
        list.add(timeCard);
      }
      timeCards.clear();
      timeCards.addAll(data);

      emit(NotificationResultState());
    }
  }
}
