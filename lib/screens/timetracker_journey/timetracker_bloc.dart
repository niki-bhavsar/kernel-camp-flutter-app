import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/call_result.dart';
import 'package:kernel_camp/data/entity/model/project.dart';
import 'package:kernel_camp/data/entity/model/time_card.dart';
import 'package:kernel_camp/data/repository/setting_repository.dart';
import 'package:kernel_camp/screens/timetracker_journey/bloc/timetracker_event.dart';
import 'package:kernel_camp/screens/timetracker_journey/bloc/timetracker_state.dart';
import 'package:kernel_camp/util/intl_util.dart';

class TimetrackerBloc extends Bloc<TimetrackerEvent, TimetrackerState> {
  final SettingRepository settingRepository;
  List<Project> projects = [];
  Map<String, List<TimeCard>> timeCards = {};
  Project? selectedProject;

  TimetrackerBloc({required this.settingRepository})
      : super(TimetrackerInitialState()) {
    on<TimetrackerFetchProjectsEvent>(_handleFetchProjectsEvent);
    on<TimetrackerFetchEvent>(_handleFetchTimeTrackerCardEvent);
  }

  _handleFetchProjectsEvent(
    TimetrackerFetchProjectsEvent event,
    Emitter<TimetrackerState> emit,
  ) async {
    emit(TimetrackerLoadingState());

    final result = await settingRepository.getProjects();

    if (result is Failure<List<Project>>) {
      final error = TimetrackerErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<List<Project>>) {
      projects.clear();
      projects.addAll(result.data.toList());
      emit(TimetrackerResultState());
    }
  }

  _handleFetchTimeTrackerCardEvent(
    TimetrackerFetchEvent event,
    Emitter<TimetrackerState> emit,
  ) async {
    emit(TimetrackerLoadingState());

    final filters = event.filters;

    final result = await settingRepository.getTimeCardData(
      filters["start_date"] ?? "",
      filters["end_date"] ?? "",
      filters["project_id"] ?? "",
    );

    if (result is Failure<List<TimeCard>>) {
      final error = TimetrackerErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<List<TimeCard>>) {
      final data = <String, List<TimeCard>>{};
      for (final timeCard in result.data) {
        final date =
            IntlUtil.timetrackerFormat(timeCard.taskDate); //timeCard.taskDate;
        var list = data[date ?? ""];
        if (list == null) {
          list = <TimeCard>[];
          data[date ?? ""] = list;
        }
        list.add(timeCard);
      }
      timeCards.clear();
      timeCards.addAll(data);

      emit(TimetrackerResultState());
    }
  }
}
