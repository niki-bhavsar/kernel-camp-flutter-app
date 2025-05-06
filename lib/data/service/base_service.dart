import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/env.dart';
import 'package:kernel_camp/data/entity/model/base_entity.dart';
import 'package:kernel_camp/data/exception/http_exception.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/client/firebase_interceptor.dart';
import 'package:kernel_camp/util/app_utils.dart';
import 'package:logging/logging.dart';

import 'client/auth_interceptor.dart';
import 'model/call_result.dart';

class BaseService {
  Dio? dio;

  BaseService() {
    final options = BaseOptions(
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(minutes: 3),
      responseType: ResponseType.plain,
      receiveDataWhenStatusError: true,
    );
    dio = Dio(options);
    dio?.interceptors.add(AuthInterceptor());
    if (!kIsWeb && !Platform.isMacOS) {
      dio?.interceptors.add(FirebaseInterceptor());
    }

    /*(dio?.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      final client = HttpClient();
      String proxy = Platform.isAndroid ? '192.168.29.86:9090' : 'localhost:9090';
      client.findProxy = (url) {
        return 'PROXY $proxy';
      };
      client.badCertificateCallback = (X509Certificate cert, String host, int port) => true;
      return client;
    };*/
  }

  Uri toApiUri(
    String route, {
    Map<String, String>? params,
  }) {
    params ??= {};
    params['route'] = route;
    return Uri.parse(Environment.baseUrl).replace(queryParameters: params);
  }

  static String getProxyUrl(String url) {
    Map<String, String> params = {"url": url, "route": "apiv2/common/getProxyImage"};
    return Uri.parse(Environment.baseUrl).replace(queryParameters: params).toString();
  }

  static Map<String, String> getHeader() {
    return {
      "Authorization": "Basic ${Environment.authCredential}",
    };
  }

  Future<CallResult<T>> safeMultipartApiCall<T>({
    required Uri uri,
    Map<String, dynamic>? params,
    required Map<String, String> files,
    required T Function(String arg) jsonParser,
    String? contentType = 'application/x-www-form-urlencoded',
  }) async {
    try {
      Logger.root.fine("Request Params: $params");

      Map<String, dynamic> formParam = {};
      params?.forEach((key, value) {
        formParam[key] = value;
      });

      await Future.forEach(files.entries, (entry) async {
        formParam[entry.key] = await MultipartFile.fromFile(entry.value);
      });

      dio?.options.headers['Content-Type'] = contentType;
      Response? response = await dio?.post(
        uri.toString(),
        data: FormData.fromMap(formParam),
      );

      final failure = _checkErrorResponse<T>(response);
      if (failure != null) return failure;

      return Success(jsonParser.call(response?.data.toString() ?? ""));
    } on Exception catch (exception, stacktrace) {
      return _parseError(exception, stacktrace);
    } catch (error, stacktrace) {
      // executed for errors of all types other than Exception
      return _parseError(error, stacktrace);
    }
  }

  Future<CallResult<T>> safePostApiCall<T>({
    required Uri uri,
    required Map<String, dynamic> params,
    required T Function(String arg) jsonParser,
    String? contentType = 'application/x-www-form-urlencoded',
  }) async {
    try {
      Logger.root.fine("Request Params: $params");

      dio?.options.headers['Content-Type'] = contentType;
      Response? response = await dio?.post(
        uri.toString(),
        data: params,
      );

      final failure = _checkErrorResponse<T>(response);
      if (failure != null) return failure;

      return Success(jsonParser.call(response?.data.toString() ?? ""));
    } on Exception catch (exception, stacktrace) {
      return _parseError(exception, stacktrace);
    } catch (error, stacktrace) {
      // executed for errors of all types other than Exception
      return _parseError(error, stacktrace);
    }
  }

  Future<CallResult<T>> safePutApiCall<T>({
    required Uri uri,
    required Map<String, dynamic> params,
    required T Function(String arg) jsonParser,
    String? contentType = 'application/x-www-form-urlencoded',
  }) async {
    try {
      Logger.root.info("Request Params: $params");
      dio?.options.headers['Content-Type'] = contentType;
      Response? response = await dio?.put(
        uri.toString(),
        data: params,
      );

      final failure = _checkErrorResponse<T>(response);
      if (failure != null) return failure;

      return Success(jsonParser.call(response?.data.toString() ?? ""));
    } on Exception catch (exception, stacktrace) {
      return _parseError(exception, stacktrace);
    } catch (error, stacktrace) {
      // executed for errors of all types other than Exception
      return _parseError(error, stacktrace);
    }
  }

  Future<CallResult<T>> safeGetApiCall<T>({
    required Uri uri,
    required T Function(String arg) jsonParser,
  }) async {
    try {
      Response? response = await dio?.get(uri.toString());

      final failure = _checkErrorResponse<T>(response);
      if (failure != null) return failure;

      return Success(jsonParser.call(response?.data.toString() ?? ""));
    } on Exception catch (exception, stacktrace) {
      return _parseError(exception, stacktrace);
    } catch (error, stacktrace) {
      // executed for errors of all types other than Exception
      return _parseError(error, stacktrace);
    }
  }

  Future<CallResult<T>> _parseError<T>(dynamic error, dynamic stacktrace) async {
    Logger.root.info("Error: $error \nStacktrace: $stacktrace");

    if (!(await AppUtils.isConnected())) {
      return Failure(
        "It seems you're not online. Try Again.",
        error: ErrorCause.networkError,
      );
    } else if (error is SocketException) {
      return Failure(
        "Failed to connect to server. Please try again later.",
        error: ErrorCause.networkError,
      );
    } else if (error is TimeoutException) {
      return Failure(
        "Connection timeout. Please try again.",
        error: ErrorCause.networkError,
      );
    } else if (error is HttpException) {
      return Failure(
        error.cause,
        code: error.code,
        entity: error.entity,
        error: ErrorCause.networkError,
      );
    } else if (error is DioException) {
      try {
        HttpException? exception = _handleResponse(error.response);
        if (exception != null) {
          return Failure(
            exception.cause,
            code: exception.code,
            entity: exception.entity,
            error: exception.error,
          );
        }
        return _genericFailure(error.response);
      } catch (e) {
        return _genericFailure(error.response);
      }
    } else if (error is Exception) {
      return Failure(
        error.toString(),
        error: ErrorCause.unknownError,
      );
    } else {
      return Failure(
        error.toString(),
        error: ErrorCause.unknownError,
      );
    }
  }

  CallResult<T>? _checkErrorResponse<T>(Response? response) {
    HttpException? exception = _handleResponse(response);
    if (exception != null) {
      return Failure(
        exception.cause,
        code: exception.code,
        entity: exception.entity,
        error: exception.error,
      );
    }
    return null;
  }

  HttpException? _handleResponse(Response? response) {
    const defaultMsg = "Something went wrong!";
    final statusCode = response?.statusCode ?? 0;
    if (statusCode >= 500 && statusCode < 600) {
      return HttpException(
        cause: defaultMsg,
        code: statusCode,
        error: ErrorCause.serverError,
      );
    } else if (statusCode == 401) {
      GetIt.instance.get<SessionPref>().clear();

      return HttpException(
        cause: "You're logged out. Please login again.",
        code: statusCode,
        error: ErrorCause.authError,
      );
    } else if (statusCode == 200) {
      final baseEntity = baseEntityFromJson(response?.data);
      if (!baseEntity.isSuccess) {
        return HttpException(
          cause: baseEntity.message.replaceAll("\\n", "\n"),
          code: statusCode,
          entity: baseEntity,
          error: ErrorCause.clientError,
        );
      }
    } else if (statusCode != 200) {
      final baseEntity = baseEntityFromJson(response?.data);
      return HttpException(
        cause: baseEntity.message.replaceAll("\\n", "\n"),
        code: statusCode,
        entity: baseEntity,
        error: ErrorCause.clientError,
      );
    }
    return null;
  }

  Future<bool> safeDownloadFile({
    required Uri fileUrl,
    required String pathname,
  }) async {
    try {
      await dio?.download(
        fileUrl.toString(),
        pathname,
        onReceiveProgress: (received, total) {
          if (total != -1) {}
        },
      );
      return true;
    } on Exception {
      return false;
    } catch (error) {
      if (kDebugMode) {
        print("Exception catch $error.");
      }
      return false;
    }
  }

  CallResult<T> _genericFailure<T>(Response? response) => Failure(
        response?.statusMessage ?? "Something went wrong!",
        code: response?.statusCode ?? 0,
        error: ErrorCause.unknownError,
      );
}
