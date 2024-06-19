
sealed class AddTimeCardState {}

class AddTimeCardInitialState extends AddTimeCardState {}

class AddTimeCardLoadingState extends AddTimeCardState {}

class AddTimeCardFetchProjectState extends AddTimeCardState {}

class AddTimeCardResultState extends AddTimeCardState {
  final bool isAddTimeCardEntry;

  AddTimeCardResultState({required this.isAddTimeCardEntry});
}

class AddTimeCardErrorState extends AddTimeCardState {
  final String error;
  final bool isAuthError;

  AddTimeCardErrorState({
    required this.error,
    required this.isAuthError,
  });
}
