sealed class ManageUserSkillsState {}

class ManageUserSkillsInitialState extends ManageUserSkillsState {}

class ManageUserSkillsLoadingState extends ManageUserSkillsState {}

class ManageUserSkillsResultState extends ManageUserSkillsState {}

class ManageUserSkillsSavedState extends ManageUserSkillsState {}

class ManageUserSkillsErrorState extends ManageUserSkillsState {
  final String error;
  final bool isAuthError;

  ManageUserSkillsErrorState({
    required this.error,
    required this.isAuthError,
  });
}
