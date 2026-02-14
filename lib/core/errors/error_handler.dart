import 'exceptions.dart';
import '../constants/string_constants.dart';

class ErrorHandler {
  static String getMessage(Exception exception) {
    if (exception is NetworkException) {
      return StringConstants.errorNetwork;
    } else if (exception is ServerException) {
      return exception.message.isNotEmpty
          ? exception.message
          : StringConstants.errorServer;
    } else if (exception is CacheException) {
      return StringConstants.errorGeneric;
    } else if (exception is ValidationException) {
      return exception.message;
    } else {
      return StringConstants.errorGeneric;
    }
  }
}
