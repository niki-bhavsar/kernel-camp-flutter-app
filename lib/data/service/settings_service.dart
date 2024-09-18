import 'package:kernel_camp/data/entity/holiday_list_entity.dart';

import '../entity/change_password_entity.dart';
import 'base_service.dart';
import 'model/call_result.dart';

class SettingsService extends BaseService {
  Future<CallResult<HolidayListEntity>> getHolidays(String officeId, String year) async {
    final uri = toApiUri(
      "apiv2/calendar/getHoliday",
      params: {
        "office_id": officeId,
        "year": year,
      },
    );
    return safeGetApiCall(uri: uri, jsonParser: holidayListEntityFromJson);
  }

  Future<CallResult<ChangePasswordEntity>> changePassword(
    String currentPassword,
    String newPassword,
  ) async {
    final uri = toApiUri("apiv2/profile/changePassword");
    final params = {
      "current_password": currentPassword,
      "new_password": newPassword,
    };
    return safePostApiCall(uri: uri, params: params, jsonParser: changePasswordEntityFromJson);
  }
}
