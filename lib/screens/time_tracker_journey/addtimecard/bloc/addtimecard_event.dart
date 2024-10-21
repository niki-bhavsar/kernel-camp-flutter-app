sealed class AddTimeCardEvent {}

class FetchProjectsEvent extends AddTimeCardEvent {
  FetchProjectsEvent();
}

class FetchTaskEvent extends AddTimeCardEvent {
  final String projectId;

  FetchTaskEvent({required this.projectId});
}

class AddTimeCardEntryEvent extends AddTimeCardEvent {
  final String projectId;
  final String taskId;
  final String taskTitle;
  final String taskDesc;
  final String taskDate;
  final String taskHours;
  final String? timeTrackerId;

  AddTimeCardEntryEvent(
      {required this.projectId,
      required this.taskId,
      required this.taskTitle,
      required this.taskDesc,
      required this.taskDate,
      required this.taskHours,
      this.timeTrackerId});
}
