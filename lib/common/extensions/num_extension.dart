import 'package:intl/intl.dart';

/// Num extension methods
extension NumExtension on num {
  /// Format as currency
  String toCurrency({String symbol = '\$'}) {
    return '$symbol${toStringAsFixed(2)}';
  }

  /// Format with thousand separators
  String formatWithSeparator() {
    return NumberFormat('#,###').format(this);
  }

  /// Convert to percentage string
  String toPercentage({int decimals = 0}) {
    return '${(this * 100).toStringAsFixed(decimals)}%';
  }
}
