import '../datasources/products_remote_data_source.dart';
import '../models/products_response_model.dart';
import '../../../../core/constants/app_constants.dart';

class ProductsRepository {
  final ProductsRemoteDataSource _remoteDataSource;

  ProductsRepository({ProductsRemoteDataSource? remoteDataSource})
    : _remoteDataSource = remoteDataSource ?? ProductsRemoteDataSource();

  Future<ProductsResponseModel> getProducts({
    int skip = 0,
    int limit = AppConstants.defaultPageSize,
  }) {
    return _remoteDataSource.getProducts(skip: skip, limit: limit);
  }

  Future<ProductsResponseModel> searchProducts({
    required String query,
    int skip = 0,
    int limit = AppConstants.defaultPageSize,
  }) {
    return _remoteDataSource.searchProducts(
      query: query,
      skip: skip,
      limit: limit,
    );
  }

  Future<ProductsResponseModel> getProductsByCategory({
    required String category,
    int skip = 0,
    int limit = AppConstants.defaultPageSize,
  }) {
    return _remoteDataSource.getProductsByCategory(
      category: category,
      skip: skip,
      limit: limit,
    );
  }

  Future<List<String>> getCategories() {
    return _remoteDataSource.getCategories();
  }
}
