
sealed class SettingState {}

class SettingInitialState extends SettingState {}

class SettingLoadingState extends SettingState {}

class SettingLogoutState extends SettingState {}

class SettingErrorState extends SettingState {
  final String error;

  SettingErrorState({
    required this.error,
  });
}


