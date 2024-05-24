
sealed class AddTimeCardState {}

class AddTimeCardInitialState extends AddTimeCardState {}

class AddTimeCardLoadingState extends AddTimeCardState {}

class AddTimeCardResultState extends AddTimeCardState {

  AddTimeCardResultState();
}

class AddTimeCardErrorState extends AddTimeCardState {
  final String error;
  final bool isAuthError;

  AddTimeCardErrorState({
    required this.error,
    required this.isAuthError,
  });
}
