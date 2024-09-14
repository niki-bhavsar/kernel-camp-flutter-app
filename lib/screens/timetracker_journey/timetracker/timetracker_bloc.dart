import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/project.dart';
import 'package:kernel_camp/data/entity/model/time_card.dart';
import 'package:kernel_camp/data/repository/timecard_repository.dart';
import 'package:kernel_camp/util/intl_util.dart';
import '../../../data/entity/project_list_entity.dart';
import '../../../data/entity/time_card_list_entity.dart';
import '../../../data/service/model/call_result.dart';
import 'bloc/timetracker_event.dart';
import 'bloc/timetracker_state.dart';

class TimetrackerBloc extends Bloc<TimetrackerEvent, TimetrackerState> {
  final TimeCardRepository timeCardRepository;
  final formKey = GlobalKey<FormState>();
  List<Project> projects = [];
  Map<String, List<TimeCard>> timeCards = {};
  Project? selectedProject;
  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;

  TimetrackerBloc({required this.timeCardRepository})
      : super(TimetrackerInitialState()) {
    on<TimetrackerFetchProjectsEvent>(_handleFetchProjectsEvent);
    on<TimetrackerFetchEvent>(_handleFetchTimeTrackerCardEvent);
  }

  _handleFetchProjectsEvent(
    TimetrackerFetchProjectsEvent event,
    Emitter<TimetrackerState> emit,
  ) async {
    emit(TimetrackerLoadingState());

    final result = await timeCardRepository.getProjects();

    if (result is Failure<ProjectListEntity>) {
      final error = TimetrackerErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<ProjectListEntity>) {
      projects.clear();
      projects.addAll(result.data.projectList.toList());
      emit(TimetrackerResultState());
    }
  }

  _handleFetchTimeTrackerCardEvent(
    TimetrackerFetchEvent event,
    Emitter<TimetrackerState> emit,
  ) async {
    emit(TimetrackerLoadingState());

    final filters = event.filters;

    final result = await timeCardRepository.getTimeCardData(
      filters["start_date"] ?? "",
      filters["end_date"] ?? "",
      filters["project_id"] ?? "",
    );

    if (result is Failure<TimeCardListEntity>) {
      final error = TimetrackerErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<TimeCardListEntity>) {
      final data = <String, List<TimeCard>>{};
      for (final timeCard in result.data.timeCardList) {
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
