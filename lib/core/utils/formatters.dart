import 'package:intl/intl.dart';

/// Formatting utilities for the app
class AppFormatters {
  AppFormatters._();

  /// Format price with currency symbol
  static String formatPrice(double price, {String currencySymbol = '£'}) {
    return '$currencySymbol${price.toStringAsFixed(2)}';
  }

  /// Format price with compact notation (e.g., £1.2K, £1.5M)
  static String formatPriceCompact(
    double price, {
    String currencySymbol = '£',
  }) {
    if (price >= 1000000) {
      return '$currencySymbol${(price / 1000000).toStringAsFixed(1)}M';
    } else if (price >= 1000) {
      return '$currencySymbol${(price / 1000).toStringAsFixed(1)}K';
    }
    return '$currencySymbol${price.toStringAsFixed(2)}';
  }

  /// Format number with thousand separators
  static String formatNumber(int number) {
    final formatter = NumberFormat('#,###');
    return formatter.format(number);
  }

  /// Format date in readable format (e.g., "Jan 15, 2024")
  static String formatDate(DateTime date) {
    return DateFormat('MMM dd, yyyy').format(date);
  }

  /// Format date and time (e.g., "Jan 15, 2024 at 3:30 PM")
  static String formatDateTime(DateTime dateTime) {
    return DateFormat('MMM dd, yyyy \'at\' h:mm a').format(dateTime);
  }

  static String formatTime(DateTime time) {
    return DateFormat('h:mm a').format(time);
  }

  /// Format delivery date range (e.g., "1-2 Days", "3-5 Days")
  static String formatDeliveryRange(int minDays, int maxDays) {
    if (minDays == maxDays) {
      return '$minDays ${minDays == 1 ? 'Day' : 'Days'}';
    }
    return '$minDays-$maxDays Days';
  }

  /// Format discount percentage
  static String formatDiscount(double percentage) {
    return '${percentage.toStringAsFixed(0)}% OFF';
  }

  /// Format rating with one decimal place
  static String formatRating(double rating) {
    return rating.toStringAsFixed(1);
  }

  /// Format review count (e.g., "117 reviews")
  static String formatReviewCount(int count) {
    if (count == 1) return '1 review';
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K reviews';
    }
    return '$count reviews';
  }

  /// Calculate discount percentage
  static double calculateDiscountPercentage(
    double originalPrice,
    double discountedPrice,
  ) {
    if (originalPrice <= 0) return 0;
    return ((originalPrice - discountedPrice) / originalPrice) * 100;
  }

  /// Format phone number (basic format)
  static String formatPhoneNumber(String phone) {
    // Remove all non-digit characters
    final digits = phone.replaceAll(RegExp(r'\D'), '');
    if (digits.length == 10) {
      return '(${digits.substring(0, 3)}) ${digits.substring(3, 6)}-${digits.substring(6)}';
    }
    return phone;
  }

  /// Format address in single line
  static String formatAddress(String street, String city, String? postcode) {
    final parts = [street, city];
    if (postcode != null && postcode.isNotEmpty) {
      parts.add(postcode);
    }
    return parts.join(', ');
  }
}
