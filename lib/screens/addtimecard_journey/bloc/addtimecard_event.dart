
sealed class AddTimeCardEvent {}

class FetchProjectsEvent extends AddTimeCardEvent {
  FetchProjectsEvent();
}

class FetchTaskEvent extends AddTimeCardEvent {
  final String projectId;

  FetchTaskEvent({required this.projectId});
}

