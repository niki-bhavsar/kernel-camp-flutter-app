import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/dashboard_entity.dart';
import 'package:kernel_camp/data/repository/dashboard_repository.dart';
import '../../../data/entity/calendar_holiday_list_entity.dart';
import '../../../data/entity/model/calendar_event.dart';
import '../../../data/entity/model/dashboard.dart';
import '../../../data/service/model/call_result.dart';
import '../../../util/intl_util.dart';
import 'bloc/home_event.dart';
import 'bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final DashboardRepository dashboardRepository;
  Dashboard? dashboardData ;
  List<CalendarEvent> eventsList = [];

  HomeBloc({required this.dashboardRepository})
      : super(HomeInitialState()) {
    on< HomeFetchEvent>(_handleHomeFetchEvent);
    on<HomeFetchCalendarEvent>(_handleHomeCalendarFetchEvent);
  }

  _handleHomeCalendarFetchEvent(
      HomeFetchCalendarEvent event,
      Emitter<HomeState> emit,
      ) async {
    emit(HomeLoadingState());

    String todayDate = IntlUtil.convertDateToSting(DateTime.now()) ?? "";
    final result = await dashboardRepository.getCalendarEvents(todayDate, todayDate);

    if (result is Failure<CalendarEventListEntity>) {
      final error = HomeErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<CalendarEventListEntity>) {
      eventsList.clear();
      eventsList.addAll(result.data.eventList.toList());
      emit(HomeResultState(iseventData: true));
    }
  }

  _handleHomeFetchEvent(
    HomeFetchEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoadingState());

    final result = await dashboardRepository.getDashboardData();

    if (result is Failure<DashboardEntity>) {
      final error = HomeErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<DashboardEntity>) {
      dashboardData = result.data.dashboardData!;
      emit(HomeResultState(iseventData: false));
    }
  }
}
