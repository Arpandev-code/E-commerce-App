/// API endpoint constants
class ApiEndpoints {
  static const String products = '/products';
  static const String searchProducts = '/products/search';
  static String productById(int id) => '/products/$id';
  static String categoryProducts(String category) =>
      '/products/category/$category';
  static const String categoryList = '/products/category-list';
  static const String categories = '/products/categories';
}
