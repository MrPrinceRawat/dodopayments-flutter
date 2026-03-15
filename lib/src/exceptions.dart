class DodoException implements Exception {
  final String message;
  final int? statusCode;
  final String? body;

  DodoException(this.message, {this.statusCode, this.body});

  @override
  String toString() => 'DodoException: $message${statusCode != null ? ' ($statusCode)' : ''}';
}

class DodoAuthException extends DodoException {
  DodoAuthException(String message, {String? body}) : super(message, statusCode: 401, body: body);
}

class DodoRateLimitException extends DodoException {
  DodoRateLimitException(String message, {String? body}) : super(message, statusCode: 429, body: body);
}

class DodoValidationException extends DodoException {
  DodoValidationException(String message, {String? body}) : super(message, statusCode: 422, body: body);
}

class DodoApiException extends DodoException {
  DodoApiException(String message, {int? statusCode, String? body}) : super(message, statusCode: statusCode, body: body);
}
