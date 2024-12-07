import 'package:kernel_camp/data/service/model/call_result.dart';

sealed class ManageUserSkillsState {}

class ManageUserSkillsInitialState extends ManageUserSkillsState {}

class ManageUserSkillsLoadingState extends ManageUserSkillsState {}

class ManageUserSkillsResultState extends ManageUserSkillsState {}

class ManageUserSkillsSavedState extends ManageUserSkillsState {}

class ManageUserSkillsErrorState extends ManageUserSkillsState {
  final String message;
  final ErrorCause? error;

  ManageUserSkillsErrorState({
    required this.message,
    required this.error,
  });
}
