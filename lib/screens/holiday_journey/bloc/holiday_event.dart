sealed class HolidayEvent {}

class HolidayFetchEvent extends HolidayEvent {
  Map<String, String> filters;

  HolidayFetchEvent({required this.filters}) {
    if (filters.isEmpty) {
      filters["officeId"] = "2";
      filters["year"] = DateTime.now().year.toString();
    }
  }
}
