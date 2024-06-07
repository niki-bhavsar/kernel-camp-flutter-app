import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/call_result.dart';
import 'package:kernel_camp/data/entity/model/project.dart';
import 'package:kernel_camp/data/entity/time_tracker_entity.dart';
import 'package:kernel_camp/data/repository/timecard_repository.dart';
import 'package:kernel_camp/screens/addtimecard_journey/bloc/addtimecard_event.dart';
import 'package:kernel_camp/screens/addtimecard_journey/bloc/addtimecard_state.dart';
import 'package:kernel_camp/data/entity/model/task.dart';

class AddTimeCardBloc extends Bloc<AddTimeCardEvent, AddTimeCardState> {
  final TimeCardRepository timeCardRepository;
  List<Project> projects = [];
  Project? selectedProject;
  Task? selectedTask;
  List<Task> tasks = [];
  String taskDate = "";
  String taskHour = "";
  String taskDesc = "";
  final formKey = GlobalKey<FormState>();

  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;

  AddTimeCardBloc({required this.timeCardRepository})
      : super(AddTimeCardInitialState()) {
    on<FetchProjectsEvent>(_handleFetchProjectsEvent);
    on<FetchTaskEvent>(_handleFetchTaskEvent);
    on<AddTimeCardEntryEvent>(_handleAddTimeCardEntryEvent);
  }

  _handleFetchProjectsEvent(
    FetchProjectsEvent event,
    Emitter<AddTimeCardState> emit,
  ) async {
    emit(AddTimeCardLoadingState());

    final result = await timeCardRepository.getProjects();

    if (result is Failure<List<Project>>) {
      final error = AddTimeCardErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<List<Project>>) {
      projects.clear();
      projects.addAll(result.data.toList());
      emit(AddTimeCardResultState(isAddTimeCardEntry: false));
    }
  }

  _handleFetchTaskEvent(
    FetchTaskEvent event,
    Emitter<AddTimeCardState> emit,
  ) async {
    emit(AddTimeCardLoadingState());
    final result = await timeCardRepository.getProjectTask(event.projectId);
    if (result is Success<List<Task>>) {
      tasks.clear();
      tasks.addAll(result.data.toList());
      emit(AddTimeCardResultState(isAddTimeCardEntry: false));
    }
  }

  _handleAddTimeCardEntryEvent(
      AddTimeCardEntryEvent event,
      Emitter<AddTimeCardState> emit,
      ) async {
    final isValidForm = formKey.currentState?.validate() ?? false;
    if (isValidForm) {

      emit(AddTimeCardLoadingState());

      final result = await timeCardRepository.manageTimeTrackerEntry(event.projectId, event.taskId, event.taskTitle, event.taskDesc, event.taskDate, event.taskHours);
      if (result is Success<TimeTrackerEntity>) {
        selectedProject = null;
        selectedTask = null;
        taskDate = "";
        taskHour = "";
        taskDesc = "";
        autoValidateMode = AutovalidateMode.disabled;

        emit(AddTimeCardResultState(isAddTimeCardEntry: true));
      }else if (result is Failure<TimeTrackerEntity>) {
        final error = AddTimeCardErrorState(
          error: result.cause,
          isAuthError: result.isAuthError(),
        );
        emit(error);
      }
    }else {
      autoValidateMode = AutovalidateMode.always;
    }

  }
}
