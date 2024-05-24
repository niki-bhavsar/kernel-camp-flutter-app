sealed class TimeOffTrackerEvent {}

class TimeOffTrackerFetchEvent extends TimeOffTrackerEvent {

}

class TimeOffTrackerFilterEvent extends TimeOffTrackerEvent {
  final Map<String, String> filter;
  TimeOffTrackerFilterEvent({required this.filter});
}
