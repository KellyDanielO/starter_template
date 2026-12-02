abstract class DataState implements Exception {
  final int status;
  final String message;

  DataState(this.status, this.message);

  @override
  String toString() => 'Something went wrong. Please try again later';
}

class DataFailure extends DataState {
  DataFailure(super.status, super.message);

  @override
  String toString() => message;
}

class NetworkFailure extends DataFailure {
  NetworkFailure(super.status, super.message);
}

class CooldownFailure extends DataFailure {
  final int retryAfterSeconds;

  CooldownFailure(super.status, super.message, this.retryAfterSeconds);
}
