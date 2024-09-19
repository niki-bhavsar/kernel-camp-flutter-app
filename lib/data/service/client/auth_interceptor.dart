import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/env.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:logging/logging.dart';

class AuthInterceptor extends Interceptor {
  @override
  onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    Logger.root.info('REQUEST[${options.method}] => PATH: ${options.path}');
    options.headers['Content-Type'] = 'application/x-www-form-urlencoded';
    options.headers['Accept'] = 'application/json';

    options.headers['Authorization'] = "Basic ${Environment.authCredential}";
    final sessionPref = GetIt.instance.get<SessionPref>();
    options.headers['Auth-Token'] = sessionPref.getAuthToken();

    if (kDebugMode) {
      options.headers.forEach((key, value) {
        Logger.root.info('HEADERS[$key] => $value');
      });

      if (options.data != null) Logger.root.info('BODY => ${options.data}');
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    Logger.root.info('RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}');
    Logger.root.info('RESPONSE => ${response.data}');
    super.onResponse(response, handler);
  }

  @override
  Future onError(DioException err, ErrorInterceptorHandler handler) async {
    Logger.root.info('ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}');
    Logger.root.info('ERROR => ${err.response?.data}');
    super.onError(err, handler);
  }
}
