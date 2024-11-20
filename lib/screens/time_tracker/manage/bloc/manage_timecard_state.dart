sealed class ManageTimeCardState {}

class ManageTimeCardInitialState extends ManageTimeCardState {}

class ManageTimeCardLoadingState extends ManageTimeCardState {}

class ManageTimeCardFetchProjectState extends ManageTimeCardState {}

class ManageTimeCardFetchTaskState extends ManageTimeCardState {}

class ManageTimeCardResultState extends ManageTimeCardState {
  final bool isAdded;
  final bool isUpdated;
  final bool isDeleted;

  ManageTimeCardResultState({
    this.isAdded = false,
    this.isUpdated = false,
    this.isDeleted = false,
  });
}

class ManageTimeCardErrorState extends ManageTimeCardState {
  final String error;
  final bool isAuthError;

  ManageTimeCardErrorState({
    required this.error,
    required this.isAuthError,
  });
}
