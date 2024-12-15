import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/base_entity.dart';
import 'package:kernel_camp/data/entity/model/project.dart';
import 'package:kernel_camp/data/entity/model/task.dart';
import 'package:kernel_camp/data/entity/model/time_card.dart';
import 'package:kernel_camp/data/entity/task_list_entity.dart';
import 'package:kernel_camp/data/entity/time_tracker_entity.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/timecard_repository.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/util/text_util.dart';

import '../../../data/entity/project_list_entity.dart';
import '../../../data/service/model/call_result.dart';
import 'bloc/manage_timecard_event.dart';
import 'bloc/manage_timecard_state.dart';

class ManageTimeCardBloc extends Bloc<ManageTimeCardEvent, ManageTimeCardState> {
  final TimeCardRepository timeCardRepository;
  final ContactRepository contactRepository;
  final SessionPref sessionPref;
  List<Project> projects = [];
  Project? selectedProject;
  Task? selectedTask;
  List<Task> tasks = [];
  String? projectId;
  String? taskId;
  final formKey = GlobalKey<FormState>();

  TextEditingController descController = TextEditingController();
  TextEditingController datePickerController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController hoursController = TextEditingController();

  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;

  ManageTimeCardBloc({
    required this.timeCardRepository,
    required this.contactRepository,
    required this.sessionPref,
    TimeCard? timeCard,
  }) : super(ManageTimeCardInitialState()) {
    on<FetchProjectsEvent>(_handleFetchProjectsEvent);
    on<FetchTaskEvent>(_handleFetchTaskEvent);
    on<AddOrUpdateTimeCardEntryEvent>(_handleAddTimeCardEntryEvent);
    on<DeleteTimeCardEntryEvent>(_handleDeleteEvent);

    if (timeCard != null) {
      nameController.text = contactRepository.getCacheContact(timeCard.tskUserId ?? "").fullName();
      descController.text = TextUtil.unescape(timeCard.taskDescription ?? "");
      hoursController.text = timeCard.taskHours.toString();
      datePickerController.text = IntlUtil.convertDateToSting(timeCard.taskDate) ?? "";
      taskId = timeCard.trackerTaskId;
      projectId = timeCard.projectId;
    } else {
      nameController.text = sessionPref.getUserName();
    }
  }

  _handleFetchProjectsEvent(
    FetchProjectsEvent event,
    Emitter<ManageTimeCardState> emit,
  ) async {
    emit(ManageTimeCardLoadingState());

    final result = await timeCardRepository.getProjects();

    if (result is Failure<ProjectListEntity>) {
      final error = ManageTimeCardErrorState(
        message: result.message,
        error: result.error,
      );
      emit(error);
    } else if (result is Success<ProjectListEntity>) {
      projects.clear();
      projects.addAll(result.data.projectList.toList());

      if (projectId != null) {
        selectedProject = projects.firstWhere((project) => project.projectId == projectId);
        projectId = null;
      }

      emit(ManageTimeCardFetchProjectState());
    }
  }

  _handleFetchTaskEvent(
    FetchTaskEvent event,
    Emitter<ManageTimeCardState> emit,
  ) async {
    await Future.delayed(Duration(milliseconds: 500));

    emit(ManageTimeCardLoadingState());
    final result = await timeCardRepository.getProjectTask(event.projectId);
    if (result is Failure<TaskListEntity>) {
      final error = ManageTimeCardErrorState(
        message: result.message,
        error: result.error,
      );
      emit(error);
    } else if (result is Success<TaskListEntity>) {
      tasks.clear();
      tasks.addAll(result.data.taskList.toList());

      if (taskId != null) {
        for (var task in tasks) {
          if (task.taskId == taskId) {
            selectedTask = task;
          }
        }
        taskId = null;
      }

      emit(ManageTimeCardFetchTaskState());
    }
  }

  _handleAddTimeCardEntryEvent(
    AddOrUpdateTimeCardEntryEvent event,
    Emitter<ManageTimeCardState> emit,
  ) async {
    final isValidForm = formKey.currentState?.validate() ?? false;
    if (isValidForm) {
      emit(ManageTimeCardLoadingState());

      final result = await timeCardRepository.manageTimeTrackerEntry(
        event.timeTrackerId ?? "",
        event.projectId,
        event.taskId,
        event.taskTitle,
        event.taskDesc,
        event.taskDate,
        event.taskHours,
      );
      if (result is Success<TimeTrackerEntity>) {
        selectedProject = null;
        selectedTask = null;
        datePickerController.clear();
        hoursController.clear();
        descController.clear();
        autoValidateMode = AutovalidateMode.disabled;

        emit(ManageTimeCardResultState(
          isAdded: event.timeTrackerId == null,
          isUpdated: event.timeTrackerId != null,
        ));
      } else if (result is Failure<TimeTrackerEntity>) {
        final error = ManageTimeCardErrorState(
          message: result.message,
          error: result.error,
        );
        emit(error);
      }
    } else {
      autoValidateMode = AutovalidateMode.always;
    }
  }

  _handleDeleteEvent(
    DeleteTimeCardEntryEvent event,
    Emitter<ManageTimeCardState> emit,
  ) async {
    final isValidForm = formKey.currentState?.validate() ?? false;
    if (isValidForm) {
      emit(ManageTimeCardLoadingState());

      final result = await timeCardRepository.deleteTimeCard(event.timeTrackerId);
      if (result is Success<BaseEntity>) {
        emit(ManageTimeCardResultState(isDeleted: true));
      } else if (result is Failure<BaseEntity>) {
        final error = ManageTimeCardErrorState(
          message: result.message,
          error: result.error,
        );
        emit(error);
      }
    } else {
      autoValidateMode = AutovalidateMode.always;
    }
  }
}
