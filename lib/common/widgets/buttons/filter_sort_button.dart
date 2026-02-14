import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../themes/app_colors.dart';
import '../../themes/app_text_styles.dart';

/// Filter/Sort button widget
class FilterSortButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final bool hasSelection;

  const FilterSortButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.hasSelection = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: hasSelection ? AppColors.primary : AppColors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: AppTextStyles.bodyMedium.copyWith(
                fontSize: 13.sp,
                fontWeight: hasSelection ? FontWeight.w600 : FontWeight.normal,
                color: hasSelection ? AppColors.primary : AppColors.textPrimary,
              ),
            ),
            SizedBox(width: 4.w),
            Icon(
              icon ?? Icons.keyboard_arrow_down,
              size: 16.sp,
              color: hasSelection ? AppColors.primary : AppColors.iconSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
