import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/dashboard_entity.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/dashboard_repository.dart';

import '../../data/entity/calendar_holiday_list_entity.dart';
import '../../data/entity/model/calendar_event.dart';
import '../../data/entity/model/contact.dart';
import '../../data/entity/model/dashboard.dart';
import '../../data/service/model/call_result.dart';
import '../../util/intl_util.dart';
import 'bloc/home_event.dart';
import 'bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final DashboardRepository dashboardRepository;
  final ContactRepository contactRepository;
  Dashboard? dashboardData;
  List<CalendarEvent> eventsList = [];
  List<Contact> contacts = [];

  HomeBloc({
    required this.dashboardRepository,
    required this.contactRepository,
  }) : super(HomeInitialState()) {
    on<HomeFetchDashboardDataEvent>(_handleHomeFetchEvent);
    on<HomeFetchCalendarEvent>(_handleHomeCalendarFetchEvent);
  }

  _handleHomeCalendarFetchEvent(
    HomeFetchCalendarEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoadingState());

    final result = await dashboardRepository.getTodayCalendarEvents();
    if (result is Failure<CalendarEventListEntity>) {
      final error = HomeErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<CalendarEventListEntity>) {
      List<CalendarEvent> eventsListNew = [];
      eventsList.clear();
      eventsList.addAll(result.data.eventList.toList());

      for (CalendarEvent eve in eventsList) {
        if (IntlUtil.convertDateToSting(eve.eventDate) ==
            IntlUtil.convertDateToSting(DateTime.now())) {
          eventsListNew.add(eve);
        }
      }
      eventsList = eventsListNew;
      _fetchContacts();
      emit(HomeResultState(isEventData: true));
    }
  }

  _handleHomeFetchEvent(
    HomeFetchDashboardDataEvent event,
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
      emit(HomeResultState(isEventData: false));
    }
  }

  Future _fetchContacts() async {
    final result = await contactRepository.getContacts();
    if (result is Success<List<Contact>>) {
      contacts = result.data;
    }
  }
}
