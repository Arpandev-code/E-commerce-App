import 'package:dio/dio.dart';
import '../../errors/exceptions.dart';

/// Error interceptor for handling API errors
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        throw NetworkException('Connection timeout');

      case DioExceptionType.badResponse:
        final statusCode = err.response?.statusCode;
        final message = err.response?.data['message'] ?? 'Server error';

        if (statusCode != null) {
          if (statusCode >= 500) {
            throw ServerException(message);
          } else if (statusCode >= 400) {
            throw ServerException(message);
          }
        }
        throw ServerException(message);

      case DioExceptionType.cancel:
        throw ServerException('Request cancelled');

      default:
        throw NetworkException('Network error occurred');
    }
  }
}
