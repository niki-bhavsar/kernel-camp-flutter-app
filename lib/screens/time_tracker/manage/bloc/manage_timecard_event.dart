sealed class ManageTimeCardEvent {}

class FetchProjectsEvent extends ManageTimeCardEvent {
  FetchProjectsEvent();
}

class FetchTaskEvent extends ManageTimeCardEvent {
  final String projectId;

  FetchTaskEvent({required this.projectId});
}

class AddOrUpdateTimeCardEntryEvent extends ManageTimeCardEvent {
  final String projectId;
  final String taskId;
  final String taskTitle;
  final String taskDesc;
  final String taskDate;
  final String taskHours;
  final String? timeTrackerId;

  AddOrUpdateTimeCardEntryEvent({
    required this.projectId,
    required this.taskId,
    required this.taskTitle,
    required this.taskDesc,
    required this.taskDate,
    required this.taskHours,
    this.timeTrackerId,
  });
}

class DeleteTimeCardEntryEvent extends ManageTimeCardEvent {
  final String timeTrackerId;

  DeleteTimeCardEntryEvent({
    required this.timeTrackerId,
  });
}
