
class HttpException implements Exception {
  final String cause;
  final int code;

  HttpException(this.cause, this.code);
}
