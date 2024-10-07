sealed class ProfileEditState {}

class ProfileEditInitialState extends ProfileEditState {}

class ProfileEditLoadingState extends ProfileEditState {}

class ProfileEditSuccessState extends ProfileEditState {
  final String message;

  ProfileEditSuccessState({
    required this.message,
  });
}

class ProfileEditErrorState extends ProfileEditState {
  final String error;

  ProfileEditErrorState({
    required this.error,
  });
}
