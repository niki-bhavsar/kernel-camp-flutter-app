sealed class TimetrackerEvent {}

class TimetrackerFetchEvent extends TimetrackerEvent {
  Map<String, String> filters;

  TimetrackerFetchEvent({required this.filters});
}

class TimetrackerFetchProjectsEvent extends TimetrackerEvent {
  TimetrackerFetchProjectsEvent();
}
