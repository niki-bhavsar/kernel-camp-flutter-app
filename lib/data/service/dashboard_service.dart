
import 'package:kernel_camp/app/env.dart';
import 'package:kernel_camp/data/entity/calendar_holiday_list_entity.dart';
import 'package:kernel_camp/data/entity/dashboard_entity.dart';
import '../../util/intl_util.dart';
import 'base_service.dart';
import 'model/call_result.dart';

class DashboardService extends BaseService {

  Future<CallResult<DashboardEntity>> getDashboard() async {
    String currentDate = IntlUtil.convertDateToSting(DateTime.now()) ?? "";
    final uri = Uri.parse("${Environment.baseUrl}?route=apiv2/contact/dashboard&year=$currentDate");
    return safeGetApiCall(
        uri: uri,
        jsonParser: dashboardEntityFromJson,
        requiredLogin: true
    );
  }

  Future<CallResult<CalendarEventListEntity>> getCalendarEvent(String startDate, String endDate) async {
    final uri = Uri.parse("${Environment.baseUrl}?route=apiv2/calendar/getCalendarEvents&start_date=$startDate&end_date=$endDate");
    return safeGetApiCall(
        uri: uri,
        jsonParser: eventListEntityFromJson,
        requiredLogin: true
    );
    // final response = await HttpClient.client.get(uri);
    //
    // Map<String, dynamic> res = json.decode(response.body);
    // Map<String, dynamic> values = res["values"];
    //
    // List<Map<String, String>> eventValues = [{}];
    // List<dynamic> anniversary = values["anniversary"];
    // List<dynamic> birthdays = values["birthdays"];
    // List<dynamic> holidays = values["holidays"];
    // List<dynamic> leaves = values["leaves"];
    //
    // for (var ann in anniversary) {
    //   Map<String, String> dict = {} ;
    //   dict["title"] = ann["title"];
    //   dict["event_type"] = "anniversary";
    //   dict["start_date"] = ann["start"];
    //   eventValues.add(dict);
    // }
    // for (var birth in birthdays) {
    //   Map<String, String> dict = {} ;
    //   dict["title"] = birth["title"];
    //   dict["event_type"] = "birthday";
    //   dict["start_date"] = birth["start"];
    //   eventValues.add(dict);
    // }
    // for (var holi in holidays) {
    //   Map<String, String> dict = {} ;
    //   dict["title"] = holi["title"];
    //   dict["event_type"] = "holiday";
    //   dict["start_date"] = holi["start"];
    //   eventValues.add(dict);
    // }
    // for (var leave in leaves) {
    //   Map<String, String> dict = {} ;
    //   dict["title"] = leave["title"];
    //   dict["event_type"] = "Leave";
    //   dict["start_date"] = leave["start"];
    //   eventValues.add(dict);
    // }
    //
    // eventValues.removeAt(0);
    // Map<String, dynamic> newResponse = {"values": eventValues};
    // newResponse["message"] =  res["message"];
    // newResponse["method"] =  res["method"];
    // newResponse["status"] =  res["status"];
    // handleErrorResponse(response);
    // final calendarEventListEntity = CalendarEventListEntity.fromRawJson(json.encode(newResponse));
    // return calendarEventListEntity.eventList;
  }
}
