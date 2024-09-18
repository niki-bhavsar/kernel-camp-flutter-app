import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:kernel_camp/app/env.dart';
import 'package:kernel_camp/data/exception/http_exception.dart';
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
  }

  Uri toApiUri(
    String route, {
    Map<String, String>? params,
  }) {
    params ??= {};
    params['route'] = route;
    return Uri.parse(Environment.baseUrl).replace(queryParameters: params);
  }

  Future<CallResult<T>> safeMultipartApiCall<T>({
    required Uri uri,
    Map<String, dynamic>? params,
    required Map<String, String> files,
    required T Function(String arg) jsonParser,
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

      Response? response = await dio?.post(
        uri.toString(),
        data: FormData.fromMap(formParam),
      );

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
  }) async {
    try {
      Logger.root.fine("Request Params: $params");

      Response? response = await dio?.post(
        uri.toString(),
        data: params,
      );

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
  }) async {
    try {
      Logger.root.info("Request Params: $params");
      Response? response = await dio?.put(
        uri.toString(),
        data: params,
      );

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
        error: ErrorCause.socketError,
      );
    } else if (error is TimeoutException) {
      return Failure(
        "Connection timeout. Please try again.",
        error: ErrorCause.timeoutError,
      );
    } else if (error is HttpException) {
      return Failure(
        error.cause,
        code: error.code,
        entity: error.entity,
        error: ErrorCause.timeoutError,
      );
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
}
