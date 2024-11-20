import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/calendar_holiday_list_entity.dart';
import 'package:kernel_camp/data/repository/dashboard_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

import 'state/calendar_state.dart';

class CalendarBloc extends Cubit<CalendarState> {
  final DashboardRepository dashboardRepository;

  CalendarBloc({
    required this.dashboardRepository,
  }) : super(CalendarInitialState());

  fetchCalendarEvent() async {
    emit(CalendarLoadingState());

    final result = await dashboardRepository.getCalendarEvents("", "");
    if (result is Failure<CalendarEventListEntity>) {
      final error = CalendarErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<CalendarEventListEntity>) {
      final eventList = result.data.eventList.toList();
      emit(CalendarResultState(events: eventList));
    }
  }
}
