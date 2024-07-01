import 'package:kernel_camp/app/env.dart';
import 'package:kernel_camp/data/entity/holiday_list_entity.dart';
import '../entity/change_password_entity.dart';
import 'base_service.dart';
import 'model/call_result.dart';

class SettingsService extends BaseService {

  Future<CallResult<HolidayListEntity>> getHolidays(String officeId, String year) async {
    final uri = Uri.parse("${Environment.baseUrl}?route=apiv2/calendar/getHoliday&office_id=$officeId&year=$year");
    return safeGetApiCall(
        uri: uri,
        jsonParser: holidayListEntityFromJson,
        requiredLogin: true
    );
  }

  Future<CallResult<ChangePasswordEntity>> changePassword(String currentPassword, String newPassword) async {
    final uri = Uri.parse("${Environment.baseUrl}?route=apiv2/profile/changePassword");
    final params = <String, dynamic>{"current_password":currentPassword,
                                     "new_password":newPassword};

    return safePostApiCall(
        uri: uri,
        params: params,
        jsonParser: changePasswordEntityFromJson,
    requiredLogin: true);
  }
}
