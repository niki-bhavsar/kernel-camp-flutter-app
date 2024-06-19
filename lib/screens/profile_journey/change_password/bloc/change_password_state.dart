
sealed class ChangePasswordState {}

class ChangePasswordInitialState extends ChangePasswordState {}

class ChangePasswordLoadingState extends ChangePasswordState {}

class ChangePasswordResultState extends ChangePasswordState {
}

class ChangePasswordErrorState extends ChangePasswordState {
  final String error;
  final bool isAuthError;

  ChangePasswordErrorState({
    required this.error,
    required this.isAuthError,
  });
}
