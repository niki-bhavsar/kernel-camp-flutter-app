import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/calendar_event.dart';
import 'package:kernel_camp/data/entity/model/call_result.dart';
import 'package:kernel_camp/data/repository/dashboard_repository.dart';
import 'package:kernel_camp/screens/calendar_journey/bloc/calendar_state.dart';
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

    if (result is Failure<List<CalendarEvent>>) {
      final error = CalendarErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<List<CalendarEvent>>) {
      final eventList = result.data.toList();
      emit(CalendarResultState(events: eventList));
    }
  }
}
