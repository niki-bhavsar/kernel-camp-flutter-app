import 'package:kernel_camp/data/entity/calendar_holiday_list_entity.dart';
import 'package:kernel_camp/data/entity/dashboard_entity.dart';

import '../entity/contact_list_entity.dart';
import 'base_service.dart';
import 'model/call_result.dart';

class DashboardService extends BaseService {
  Future<CallResult<DashboardEntity>> getDashboard(String date) async {
    final uri = toApiUri("apiv2/contact/dashboard", params: {
      "date": date,
    });
    return safeGetApiCall(uri: uri, jsonParser: dashboardEntityFromJson);
  }

  Future<CallResult<CalendarEventListEntity>> getCalendarEvent(
    String startDate,
    String endDate,
  ) async {
    final uri = toApiUri("apiv2/calendar/getCalendarEvents", params: {
      "start_date": startDate,
      "end_date": endDate,
    });
    return safeGetApiCall(uri: uri, jsonParser: eventListEntityFromJson);
  }

  Future<CallResult<ContactListEntity>> getContacts() {
    final uri = toApiUri("apiv2/contact/get");
    return safeGetApiCall(
      uri: uri,
      jsonParser: contactListEntityFromJson,
    );
  }
}
