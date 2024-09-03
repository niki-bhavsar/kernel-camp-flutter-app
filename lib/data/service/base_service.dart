import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:get_it/get_it.dart';
import 'package:http/http.dart';
import 'package:kernel_camp/data/entity/model/base_entity.dart';
import 'package:kernel_camp/data/exception/http_exception.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/client/auth_client.dart';
import 'package:kernel_camp/util/app_utils.dart';
import 'package:logging/logging.dart';

import '../../app/env.dart';
import 'client/http_client.dart';
import 'model/call_result.dart';

class BaseService {
  handleResponse(Response response) {
    Logger.root.info("Response Code: ${response.statusCode}");
    Logger.root.info("Response Body: ${response.body}");

    const defaultMsg = "Something went wrong!";
    if (response.statusCode == 500) {
      throw HttpException(
        cause: defaultMsg,
        code: response.statusCode,
        error: ErrorCause.serverError,
      );
    } else if (response.statusCode == 401) {
      GetIt.instance.get<SessionPref>().clear();

      throw HttpException(
        cause: "You're logged out. Please login again.",
        code: response.statusCode,
        error: ErrorCause.authError,
      );
    } else if (response.statusCode != 200) {
      final baseEntity = baseEntityFromJson(response.body);
      throw HttpException(
        cause: baseEntity.message.replaceAll("\\n", "\n"),
        code: response.statusCode,
        entity: baseEntity,
        error: ErrorCause.clientError,
      );
    } else if (response.statusCode == 200) {
      final baseEntity = baseEntityFromJson(response.body);
      if (!baseEntity.isSuccess) {
        throw HttpException(
          cause: baseEntity.message.replaceAll("\\n", "\n"),
          code: response.statusCode,
          entity: baseEntity,
          error: ErrorCause.clientError,
        );
      }
    }
  }

  Future<CallResult<T>> safeMultipartApiCall<T>({
    bool requiredLogin = false,
    required Uri uri,
    Map<String, dynamic>? params,
    required Map<String, String> files,
    required T Function(String arg) jsonParser,
  }) async {
    try {
      Logger.root.info("Request Url: $uri");
      Logger.root.info("Request Method: POST");
      Logger.root.info("Request Params: $params");

      MultipartRequest request = MultipartRequest("POST", uri);

      final sessionPref = GetIt.instance.get<SessionPref>();
      final headers = <String, String>{
        'Authorization': "Basic ${Environment.authCredential}",
        'Auth-Token': sessionPref.getAuthToken()
      };

      request.headers.addAll(headers);

      files.forEach((key, path) async {
        request.files.add(await MultipartFile.fromPath(key, path));
      });

      params?.forEach((key, value) async {
        request.fields[key] = value.toString();
      });

      StreamedResponse streamedResponse = await request.send();
      Response response = await Response.fromStream(streamedResponse);

      handleResponse(response);

      return Success(jsonParser.call(response.body));
    } on Exception catch (exception, stacktrace) {
      return _parseError(exception, stacktrace);
    } catch (error, stacktrace) {
      // executed for errors of all types other than Exception
      return _parseError(error, stacktrace);
    }
  }

  Future<CallResult<T>> safePostApiCall<T>({
    bool requiredLogin = false,
    required Uri uri,
    required Map<String, dynamic> params,
    required T Function(String arg) jsonParser,
  }) async {
    try {
      Logger.root.info("Request Url: $uri");
      Logger.root.info("Request Method: POST");
      Logger.root.info("Request Params: $params");

      final client = requiredLogin ? authClient : httpClient;
      Response response = await client.post(
        uri,
        body: params,
      );

      handleResponse(response);

      return Success(jsonParser.call(response.body));
    } on Exception catch (exception, stacktrace) {
      return _parseError(exception, stacktrace);
    } catch (error, stacktrace) {
      // executed for errors of all types other than Exception
      return _parseError(error, stacktrace);
    }
  }

  Future<CallResult<T>> safePutApiCall<T>({
    bool requiredLogin = false,
    required Uri uri,
    required Map<String, dynamic> params,
    required T Function(String arg) jsonParser,
  }) async {
    try {
      Logger.root.info("Request Url: $uri");
      Logger.root.info("Request Method: POST");
      Logger.root.info("Request Params: $params");

      final client = requiredLogin ? authClient : httpClient;
      Response response = await client.put(
        uri,
        body: jsonEncode(params),
      );

      handleResponse(response);

      return Success(jsonParser.call(response.body));
    } on Exception catch (exception, stacktrace) {
      return _parseError(exception, stacktrace);
    } catch (error, stacktrace) {
      // executed for errors of all types other than Exception
      return _parseError(error, stacktrace);
    }
  }

  Future<CallResult<T>> safeGetApiCall<T>({
    required Uri uri,
    bool requiredLogin = false,
    required T Function(String arg) jsonParser,
  }) async {
    try {
      Logger.root.info("Request Url: $uri");
      final client = requiredLogin ? authClient : httpClient;
      final response = await client.get(uri);
      handleResponse(response);
      return Success(jsonParser.call(response.body));
    } on Exception catch (exception, stacktrace) {
      return _parseError(exception, stacktrace);
    } catch (error, stacktrace) {
      // executed for errors of all types other than Exception
      return _parseError(error, stacktrace);
    }
  }

  Future<CallResult<T>> _parseError<T>(
      dynamic error, dynamic stacktrace) async {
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
