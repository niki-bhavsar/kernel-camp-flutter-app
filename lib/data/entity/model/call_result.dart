
sealed class CallResult {}

class Success<T> extends CallResult {
  T data;
  Success(this.data);
}

class Failure extends CallResult {
  String cause;
  Failure(this.cause);
}

class NetworkError extends CallResult {
}
