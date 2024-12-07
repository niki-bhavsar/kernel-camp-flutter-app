import 'package:kernel_camp/data/entity/model/base_entity.dart';

sealed class CallResult<T> {}

class Success<T> extends CallResult<T> {
  T data;

  Success(this.data);
}

class Failure<T> extends CallResult<T> {
  String message;
  int code;
  BaseEntity? entity;
  ErrorCause? error;

  Failure(
    this.message, {
    this.code = 0,
    this.entity,
    this.error,
  });

  bool isAuthError() => code == 401;
}

class NetworkError<T> extends CallResult<T> {}

enum ErrorCause {
  networkError,
  serverError,
  clientError,
  authError,
  unknownError;

  bool isAuthError() => this == ErrorCause.authError;
}
