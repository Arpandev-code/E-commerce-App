import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Application dimensions and spacing (responsive using ScreenUtil)
class AppDimensions {
  AppDimensions._();

  // Spacing
  static double get spacingXs => 4.w;
  static double get spacingSm => 8.w;
  static double get spacingMd => 16.w;
  static double get spacingLg => 24.w;
  static double get spacingXl => 32.w;
  static double get spacingXxl => 48.w;

  // Border radius
  static double get radiusXs => 4.r;
  static double get radiusSm => 8.r;
  static double get radiusMd => 12.r;
  static double get radiusLg => 16.r;
  static double get radiusXl => 24.r;
  static double get radiusRound => 100.r;

  // Component sizes
  static double get buttonHeight => 50.h;
  static double get inputHeight => 48.h;
  static double get appBarHeight => 56.h;
  static double get bottomNavHeight => 60.h;

  // Icon sizes
  static double get iconXs => 16.sp;
  static double get iconSm => 20.sp;
  static double get iconMd => 24.sp;
  static double get iconLg => 32.sp;
  static double get iconXl => 48.sp;

  // Product card
  static double get productCardWidth => 190.w;
  static double get productCardHeight => 220.h;
  static double get productImageHeight => 140.h;
  static const double productGridAspectRatio = 0.75;
}
