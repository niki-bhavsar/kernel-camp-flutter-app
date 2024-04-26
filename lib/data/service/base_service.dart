import 'package:http/http.dart';
import 'package:kernel_camp/data/entity/base_entity.dart';
import 'package:kernel_camp/data/exception/http_exception.dart';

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

    print("Status: ${response.statusCode}");
    print("Response: ${response.body}");
    final baseEntity = baseEntityFromMap(response.body);
    if (baseEntity.status == 0) {
      throw HttpException(
        baseEntity.message ?? defaultMsg,
        response.statusCode,
      );
    }
  }
}
