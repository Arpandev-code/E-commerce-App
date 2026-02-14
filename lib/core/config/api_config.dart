class ApiConfig {
  static const String baseUrl = 'https://dummyjson.com';

  // Timeout settings
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // API version
  static const String apiVersion = 'v1';
}
