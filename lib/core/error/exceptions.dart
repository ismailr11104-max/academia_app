class AppException implements Exception {
  final String message;
  final String? code;

  const AppException({
    required this.message,
    this.code,
  });
}

class NetworkException extends AppException {
  const NetworkException({
    super.message = 'Network connection failed.',
    super.code,
  });
}

class ServerException extends AppException {
  const ServerException({
    super.message = 'Server error occurred.',
    super.code,
  });
}

class CacheException extends AppException {
  const CacheException({
    super.message = 'Local storage error occurred.',
    super.code,
  });
}
