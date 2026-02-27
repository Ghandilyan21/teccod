/// Thrown when an API request fails (4xx, 5xx, timeout, or no internet).
class ApiException implements Exception {
  const ApiException({
    required this.message,
    this.statusCode,
    this.errorCode,
  });

  final String message;
  final int? statusCode;
  final String? errorCode;

  bool get isClientError => statusCode != null && statusCode! >= 400 && statusCode! < 500;
  bool get isServerError => statusCode != null && statusCode! >= 500;
  bool get isNetworkError => statusCode == null && message.isNotEmpty;

  @override
  String toString() => 'ApiException(message: $message, statusCode: $statusCode, errorCode: $errorCode)';
}
