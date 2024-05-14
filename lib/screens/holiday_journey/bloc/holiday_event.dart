sealed class HolidayEvent {}

class HolidayFetchEvent extends HolidayEvent {
  Map<String, String> filters;

  HolidayFetchEvent({required this.filters});
}
