import 'package:kernel_camp/app/env.dart';
import 'package:kernel_camp/data/client/http_client.dart';
import 'package:kernel_camp/data/entity/holiday_list_entity.dart';
import 'package:kernel_camp/data/entity/model/holiday.dart';
import '../entity/change_password_entity.dart';
import 'base_service.dart';

class SettingsService extends BaseService {

  Future<List<Holiday>> getHolidays(String officeId, String year) async {
    final uri = Uri.parse("${Environment.baseUrl}?route=apiv2/calendar/getHoliday&office_id=$officeId&year=$year");
    final response = await HttpClient.client.get(uri);
    handleErrorResponse(response);
    final holidayListEntity = HolidayListEntity.fromRawJson(response.body);
    return holidayListEntity.holidayList;
  }

  Future<ChangePasswordEntity> changePassword(String currentPassword, String newPassword) async {
    final uri = Uri.parse("${Environment.baseUrl}?route=apiv2/profile/changePassword");

    final params = {};
    params["current_password"] = currentPassword;
    params["new_password"] = newPassword;
    final response = await HttpClient.client.post(uri, body: params);
    handleErrorResponse(response);
    return changePasswordEntityFromJson(response.body);
  }
}
