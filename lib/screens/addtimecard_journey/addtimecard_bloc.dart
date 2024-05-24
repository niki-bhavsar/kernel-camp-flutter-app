import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/call_result.dart';
import 'package:kernel_camp/data/entity/model/project.dart';
import 'package:kernel_camp/data/repository/setting_repository.dart';
import 'package:kernel_camp/screens/addtimecard_journey/bloc/addtimecard_event.dart';
import 'package:kernel_camp/screens/addtimecard_journey/bloc/addtimecard_state.dart';
import 'package:kernel_camp/data/entity/model/task.dart';

class AddTimeCardBloc extends Bloc<AddTimeCardEvent, AddTimeCardState> {
  final SettingRepository settingRepository;
  List<Project> projects = [];
  Project? selectedProject;
  Task? selectedTask;
  List<Task> tasks = [];

  // project list
  // selected project
  // task list

  AddTimeCardBloc({required this.settingRepository})
      : super(AddTimeCardInitialState()) {
    on<FetchProjectsEvent>(_handleFetchProjectsEvent);
    on<FetchTaskEvent>(_handleFetchTaskEvent);
  }

  _handleFetchProjectsEvent(
    FetchProjectsEvent event,
    Emitter<AddTimeCardState> emit,
  ) async {
    emit(AddTimeCardLoadingState());

    final result = await settingRepository.getProjects();

    if (result is Failure<List<Project>>) {
      final error = AddTimeCardErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<List<Project>>) {
      projects.clear();
      projects.addAll(result.data.toList());
      emit(AddTimeCardResultState());
    }
  }

  _handleFetchTaskEvent(
    FetchTaskEvent event,
    Emitter<AddTimeCardState> emit,
  ) async {
    emit(AddTimeCardLoadingState());
    final result = await settingRepository.getProjectTask(event.projectId);
    if (result is Success<List<Task>>) {
      tasks.clear();
      tasks.addAll(result.data.toList());
      emit(AddTimeCardResultState());
    }
  }
}
