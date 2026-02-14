import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/utils/logger.dart';
import '../../config/app_config.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (AppConfig.enableLogging) {
      Logger.info('REQUEST[${options.method}] => PATH: ${options.path}');
      Logger.debug('Headers: ${options.headers}');
      Logger.debug('QueryParameters: ${options.queryParameters}');
      Logger.debug('Data: ${options.data}');
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (AppConfig.enableLogging) {
      Logger.success(
        'RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}',
      );
      Logger.debug('Data: ${response.data}');
    }
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (AppConfig.enableLogging) {
      Logger.error(
        'ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}',
      );
      Logger.error('Message: ${err.message}');
    }
    super.onError(err, handler);
  }
}
