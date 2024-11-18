class ManagePersonalPreferenceState {}

class ManagePersonalPreferenceInitialState extends ManagePersonalPreferenceState {}

class ManagePersonalPreferenceLoadingState extends ManagePersonalPreferenceState {}

class ManagePersonalPreferenceResultState extends ManagePersonalPreferenceState {
  final bool isGetPreference;
  ManagePersonalPreferenceResultState(this.isGetPreference);
}

class ManagePersonalPreferenceErrorState extends ManagePersonalPreferenceState {
  final String error;
  final bool isAuthError;

  ManagePersonalPreferenceErrorState({
    required this.error,
    required this.isAuthError,
  });
}
