import 'package:dio/dio.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/dio_client.dart';
import '../models/products_response_model.dart';

class ProductsRemoteDataSource {
  final DioClient _client;

  ProductsRemoteDataSource({DioClient? client})
    : _client = client ?? DioClient();

  Future<ProductsResponseModel> getProducts({
    int skip = 0,
    int limit = AppConstants.defaultPageSize,
  }) async {
    try {
      final response = await _client.get(
        ApiEndpoints.products,
        queryParameters: {'skip': skip, 'limit': limit},
      );
      return ProductsResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e, 'Failed to fetch products');
    }
  }

  Future<ProductsResponseModel> searchProducts({
    required String query,
    int skip = 0,
    int limit = AppConstants.defaultPageSize,
  }) async {
    try {
      final response = await _client.get(
        ApiEndpoints.searchProducts,
        queryParameters: {'q': query, 'skip': skip, 'limit': limit},
      );
      return ProductsResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e, 'Failed to search products');
    }
  }

  Future<ProductsResponseModel> getProductsByCategory({
    required String category,
    int skip = 0,
    int limit = AppConstants.defaultPageSize,
  }) async {
    try {
      final response = await _client.get(
        ApiEndpoints.categoryProducts(category),
        queryParameters: {'skip': skip, 'limit': limit},
      );
      return ProductsResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e, 'Failed to fetch category products');
    }
  }

  Future<List<String>> getCategories() async {
    try {
      final response = await _client.get(ApiEndpoints.categoryList);
      return (response.data as List<dynamic>).cast<String>();
    } on DioException catch (e) {
      throw _handleDioError(e, 'Failed to fetch categories');
    }
  }

  /// Maps DioException to typed AppException for the error handling layer
  AppException _handleDioError(DioException e, String fallback) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.connectionError) {
      return NetworkException('Connection timeout');
    }
    if (e.type == DioExceptionType.badResponse) {
      return ServerException(e.response?.data?['message'] ?? fallback);
    }
    return NetworkException(fallback);
  }
}
