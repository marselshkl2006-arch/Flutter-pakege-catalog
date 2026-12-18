sealed class LoadException implements Exception {
  const LoadException();
}

final class TimeoutLoadException extends LoadException {
  const TimeoutLoadException();
}

final class NoConnectionLoadException extends LoadException {
  const NoConnectionLoadException();
}

final class NotFoundLoadException extends LoadException {
  const NotFoundLoadException();
}

final class ServerLoadException extends LoadException {
  final int? code;
  const ServerLoadException(this.code);
}
