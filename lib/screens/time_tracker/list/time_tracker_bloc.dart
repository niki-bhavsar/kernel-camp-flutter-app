import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/project.dart';
import 'package:kernel_camp/data/entity/model/time_card.dart';
import 'package:kernel_camp/data/entity/project_list_entity.dart';
import 'package:kernel_camp/data/entity/time_card_list_entity.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/timecard_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/util/intl_util.dart';

import '../filter/model/time_tracker_filter.dart';
import 'bloc/time_tracker_event.dart';
import 'bloc/time_tracker_state.dart';

class TimeTrackerBloc extends Bloc<TimeTrackerEvent, TimeTrackerState> {
  final TimeCardRepository timeCardRepository;
  final ContactRepository contactRepository;
  final formKey = GlobalKey<FormState>();

  List<Project> projects = [];
  Map<String, List<TimeCard>> timeCards = {};

  late TimeTrackerFilter filter;
  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;

  TimeTrackerBloc({
    required this.timeCardRepository,
    required this.contactRepository,
  }) : super(TimeTrackerInitialState()) {
    filter = TimeTrackerFilter(loggedInContact: contactRepository.getContact());
    filter.reset();
    on<TimeTrackerFetchProjectEvent>(_handleFetchProjectsEvent);
    on<TimeTrackerFetchEvent>(_handleFetchTimeTrackerCardEvent);
  }

  _handleFetchProjectsEvent(
    TimeTrackerFetchProjectEvent event,
    Emitter<TimeTrackerState> emit,
  ) async {
    emit(TimeTrackerLoadingState());

    final result = await timeCardRepository.getProjects();

    if (result is Failure<ProjectListEntity>) {
      final error = TimeTrackerErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<ProjectListEntity>) {
      projects.clear();
      projects.addAll(result.data.projectList.toList());
      emit(TimeTrackerResultState());
    }
  }

  _handleFetchTimeTrackerCardEvent(
    TimeTrackerFetchEvent event,
    Emitter<TimeTrackerState> emit,
  ) async {
    emit(TimeTrackerLoadingState());

    final result = await timeCardRepository.getTimeCardData(
      IntlUtil.convertDateToSting(filter.startDate) ?? "",
      IntlUtil.convertDateToSting(filter.endDate) ?? "",
      filter.project?.projectId ?? "",
      filter.contact?.id ?? "",
    );

    if (result is Failure<TimeCardListEntity>) {
      final error = TimeTrackerErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<TimeCardListEntity>) {
      final data = <String, List<TimeCard>>{};
      final timeCardList = result.data.timeCardList;
      timeCardList.sort((a, b) {
        var date1 = a.taskDate;
        var date2 = b.taskDate;
        if (date1 == null || date2 == null) return 0;
        return date2.compareTo(date1);
      });

      for (final timeCard in timeCardList) {
        final date = IntlUtil.timetrackerFormat(timeCard.taskDate);
        var list = data[date ?? ""];
        if (list == null) {
          list = <TimeCard>[];
          data[date ?? ""] = list;
        }
        list.add(timeCard);
      }
      timeCards.clear();
      timeCards.addAll(data);

      emit(TimeTrackerResultState());
    }
  }

  void setFilter(TimeTrackerFilter filter) {
    this.filter = filter;
    add(TimeTrackerFetchEvent());
  }
}
