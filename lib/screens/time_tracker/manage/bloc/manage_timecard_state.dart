import 'package:kernel_camp/data/service/model/call_result.dart';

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
  final String message;
  final ErrorCause? error;

  ManageTimeCardErrorState({
    required this.message,
    required this.error,
  });
}
