/// General application constants
class AppConstants {
  AppConstants._();

  // App information
  static const String appName = 'E-Commerce App';
  static const String appVersion = '1.0.0';

  // API Configuration
  static const String baseUrl = 'https://dummyjson.com';
  static const String apiVersion = 'v1';

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Debounce & Search
  static const Duration searchDebounce = Duration(milliseconds: 500);
  static const int maxRecentSearches = 5;

  // Cache
  static const Duration cacheExpiry = Duration(hours: 24);
  static const int imageCacheDuration = 7; // days

  // Delivery
  static const int minDeliveryDays = 1;
  static const int maxDeliveryDays = 7;
  static const double freeShippingThreshold = 50.0; // £50

  // Cart
  static const int maxCartItems = 99;
  static const int minCartQuantity = 1;

  // Rating
  static const double minRating = 0.0;
  static const double maxRating = 5.0;

  // Price
  static const String defaultCurrency = '£';
  static const String currencyCode = 'GBP';

  // Images
  static const String placeholderImage = 'assets/images/placeholder.png';

  // Animation durations (milliseconds)
  static const int shortAnimationDuration = 200;
  static const int mediumAnimationDuration = 300;
  static const int longAnimationDuration = 500;
}
