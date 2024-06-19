
sealed class AddTimeOffState {}

class AddTimeOffInitialState extends AddTimeOffState {}

class AddTimeOffLoadingState extends AddTimeOffState {}

class AddTimeOffResultState extends AddTimeOffState {
}

class AddTimeOffErrorState extends AddTimeOffState {
  final String error;
  final bool isAuthError;

  AddTimeOffErrorState({
    required this.error,
    required this.isAuthError,
  });
}
