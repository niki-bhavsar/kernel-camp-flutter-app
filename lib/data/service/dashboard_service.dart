import 'package:kernel_camp/app/env.dart';
import 'package:kernel_camp/data/client/http_client.dart';
import 'package:kernel_camp/data/entity/dashboard_entity.dart';
import '../../util/intl_util.dart';
import 'base_service.dart';

class DashboardService extends BaseService {

  Future<DashboardEntity> getDashboard() async {
    String currentDate = IntlUtil.convertDateToSting(DateTime.now()) ?? "";

    final uri = Uri.parse("${Environment.baseUrl}?route=apiv2/contact/dashboard&year=$currentDate");

    final response = await HttpClient.client.get(uri);
    handleErrorResponse(response);
    return dashboardEntityFromJson(response.body);

  }


}
