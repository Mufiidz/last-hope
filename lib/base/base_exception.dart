abstract class BaseException implements Exception {
  final String message;

  BaseException(this.message);

  @override
  String toString() => message;
}

class ErrorException extends BaseException {
  ErrorException(super.message);

  @override
  String toString() => 'Exception: $message';
}

class ValidationException extends BaseException {
  final Map<String, String> errorMessages;
  new(super.message, this.errorMessages);
}
