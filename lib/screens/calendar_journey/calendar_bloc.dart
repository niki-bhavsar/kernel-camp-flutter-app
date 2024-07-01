import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/repository/dashboard_repository.dart';
import 'package:kernel_camp/screens/calendar_journey/bloc/calendar_state.dart';
import '../../data/entity/calendar_holiday_list_entity.dart';
import '../../data/service/model/call_result.dart';
import 'bloc/calendar_events.dart';

class CalendarBloc extends Bloc<CalendarEvents, CalendarState> {
  final DashboardRepository dashboardRepository;

  CalendarBloc({required this.dashboardRepository})
      : super(CalendarInitialState()) {
    on<CalendarFetchEvent>(_handleCalendarFetchEvent);
  }

  _handleCalendarFetchEvent(
      CalendarFetchEvent event,
    Emitter<CalendarState> emit,
  ) async {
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
