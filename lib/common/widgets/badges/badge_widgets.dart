import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../themes/app_colors.dart';
import '../../themes/app_text_styles.dart';

/// Delivery/Discount badge widget
class DeliveryBadge extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? textColor;
  final IconData? icon;

  const DeliveryBadge({
    super.key,
    required this.text,
    this.backgroundColor,
    this.textColor,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.primary.withOpacity(0.15),
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14.sp, color: textColor ?? AppColors.primary),
            SizedBox(width: 4.w),
          ],
          Text(
            text,
            style: AppTextStyles.caption.copyWith(
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              color: textColor ?? AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}

/// Discount percentage badge
class DiscountBadge extends StatelessWidget {
  final double percentage;
  final Color? backgroundColor;
  final Color? textColor;

  const DiscountBadge({
    super.key,
    required this.percentage,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.discount,
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Text(
        '-${percentage.toStringAsFixed(0)}%',
        style: AppTextStyles.caption.copyWith(
          fontSize: 11.sp,
          fontWeight: FontWeight.bold,
          color: textColor ?? Colors.white,
        ),
      ),
    );
  }
}
