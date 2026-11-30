sealed class LoadException implements Exception {
  final String message;
  const LoadException(this.message);
}

final class TimeoutLoadException extends LoadException {
  const TimeoutLoadException() : super('Превышено время ожидания');
}

final class NoConnectionLoadException extends LoadException {
  const NoConnectionLoadException() : super('Нет подключения к интернету');
}

final class NotFoundLoadException extends LoadException {
  const NotFoundLoadException() : super('Не найдено');
}

final class ServerLoadException extends LoadException {
  final int? code;
  const ServerLoadException(this.code) : super('Ошибка сервера');
}
