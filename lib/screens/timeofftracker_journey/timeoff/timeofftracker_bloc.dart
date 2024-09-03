import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/time_off.dart';
import 'package:kernel_camp/data/entity/time_off_list_entity.dart';
import 'package:kernel_camp/data/repository/timeoff_repository.dart';
import '../../../data/service/model/call_result.dart';
import 'bloc/timeofftracker_event.dart';
import 'bloc/timeofftracker_state.dart';

class TimeOffTrackerBloc
    extends Bloc<TimeOffTrackerEvent, TimeOffTrackerState> {
  final TimeOffRepository timeOffRepository;

  TimeOffListEntity? entity;

  TimeOffTrackerBloc({required this.timeOffRepository})
      : super(TimeOffTrackerInitialState()) {
    on<TimeOffTrackerFetchEvent>(_handleTimeOffTrackerFetchEvent);
    on<TimeOffTrackerFilterEvent>(_handleTimeOffTrackerFilterEvent);
  }

  _handleTimeOffTrackerFetchEvent(
    TimeOffTrackerFetchEvent event,
    Emitter<TimeOffTrackerState> emit,
  ) async {
    emit(TimeOffTrackerLoadingState());

    final result = await timeOffRepository.getTimeOffList();

    if (result is Failure<TimeOffListEntity>) {
      final error = TimeOffTrackerErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<TimeOffListEntity>) {
      final timeOffList = result.data;
      entity = result.data;
      emit(TimeOffTrackerResultState(timeOffList: timeOffList));
    }
  }

  _handleTimeOffTrackerFilterEvent(
    TimeOffTrackerFilterEvent event,
    Emitter<TimeOffTrackerState> emit,
  ) {
    List<TimeOff>? filteredList = entity?.timeOffList;
    List<TimeOff>? newFilteredList = [];
    newFilteredList = filteredList;

    if (event.filter.containsKey("leave")) {
      if (event.filter["leave"] == "Past") {
        newFilteredList = filteredList
            ?.where(
                (timeOff) => timeOff.startDate!.compareTo(DateTime.now()) < 0)
            .toList();
      } else {
        newFilteredList = filteredList
            ?.where(
                (timeOff) => timeOff.startDate!.compareTo(DateTime.now()) > 0)
            .toList();
      }
    }
    if (event.filter.containsKey("status")) {
      newFilteredList = newFilteredList
          ?.where((timeOff) => timeOff.status == event.filter["status"])
          .toList();
    }
    if (event.filter.containsKey("type")) {
      if (event.filter["type"] == "Full Day") {
        newFilteredList =
            newFilteredList?.where((timeOff) => timeOff.hours == 8).toList();
      } else {
        newFilteredList =
            newFilteredList?.where((timeOff) => timeOff.hours! < 8).toList();
      }
    }
    if (kDebugMode) {
      print(newFilteredList);
    }
    TimeOffListEntity newEntity = TimeOffListEntity(
        message: entity?.message,
        status: entity?.status,
        timeOffList: newFilteredList ?? [],
        leaveInfo: entity?.leaveInfo,
        managers: entity?.managers);

    emit(TimeOffTrackerResultState(timeOffList: newEntity));
  }
}
