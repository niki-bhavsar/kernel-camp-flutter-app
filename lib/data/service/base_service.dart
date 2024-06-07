import 'package:get_it/get_it.dart';
import 'package:http/http.dart';
import 'package:kernel_camp/data/entity/base_entity.dart';
import 'package:kernel_camp/data/exception/http_exception.dart';
import 'package:logging/logging.dart';

import '../../app/env.dart';
import '../entity/time_off_tracker_entity.dart';
import '../preference/session_pref.dart';

class BaseService {
  handleErrorResponse(Response response) {
    const defaultMsg = "Something went wrong!";
    if (response.statusCode == 500) {
      throw HttpException(defaultMsg, response.statusCode);
    } else if (response.statusCode == 401) {
      throw HttpException(
        "You're logged out. Please login again.",
        response.statusCode,
      );
    }

    final baseEntity = baseEntityFromMap(response.body);
    if (baseEntity.status == 0) {
      throw HttpException(
        baseEntity.message ?? defaultMsg,
        response.statusCode,
      );
    }
  }

  handleResponse(Response response) {

    const defaultMsg = "Something went wrong!";
    if (response.statusCode == 500) {
      final baseEntity = baseEntityFromMap(response.body);

      throw HttpException(
        baseEntity.message ?? defaultMsg,
        response.statusCode,
      );
    } else if (response.statusCode == 401) {
      throw HttpException(
        "You're logged out. Please login again.",
        response.statusCode,
      );
    } else if (response.statusCode != 200) {
      final baseEntity = baseEntityFromMap(response.body);
      throw HttpException(
        baseEntity.message!.replaceAll("\\n", "\n"),
        response.statusCode,
      );
    }
  }

  Future<TimeOffTrackerEntity> safeMultipartApiCall({
    bool requiredLogin = false,
    required Uri uri,
    Map<String, dynamic>? params,
    required Map<String, String> files,
  }) async {
      Logger.root.info("Request Url: $uri");
      Logger.root.info("Request Method: POST");
      Logger.root.info("Request Params: $params");

      MultipartRequest request = MultipartRequest("POST", uri);

      final sessionPref = GetIt.instance.get<SessionPref>();
      final headers = <String, String>{'Authorization': "Basic ${Environment.authCredential}",
                                       'Auth-Token': sessionPref.getAuthToken()};
      request.headers.addAll(headers);
      Logger.root.info("Auth-Token: ${request.headers['Auth-Token']}");
      Logger.root.info("Authorization: ${request.headers['Authorization']}");

      files.forEach((key, path) async {
        request.files.add(await MultipartFile.fromPath(key, path));
      });

      params?.forEach((key, value) async {
        request.fields[key] = value.toString();
      });

      StreamedResponse streamedResponse = await request.send();
      Response response = await Response.fromStream(streamedResponse);
     handleResponse(response);

      return TimeOffTrackerEntity.fromRawJson(response.body);
  }


}
