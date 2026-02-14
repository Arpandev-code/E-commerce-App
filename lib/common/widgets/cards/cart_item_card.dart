import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../themes/app_colors.dart';
import '../../themes/app_text_styles.dart';

import '../images/cached_image.dart';

/// Cart item card widget
class CartItemCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final double price;
  final int quantity;
  final Function(int) onQuantityChanged;
  final VoidCallback? onRemove;
  final bool isSelected;
  final VoidCallback? onSelectionToggle;

  const CartItemCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.price,
    required this.quantity,
    required this.onQuantityChanged,
    this.onRemove,
    this.isSelected = false,
    this.onSelectionToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 8.h),
      decoration: BoxDecoration(color: Colors.transparent),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Selection checkbox
          if (onSelectionToggle != null) ...[
            GestureDetector(
              onTap: onSelectionToggle,
              child: Container(
                width: 24.w,
                height: 24.w,
                margin: EdgeInsets.only(right: 16.w),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.secondaryLight
                      : const Color(0xFFE0E0E0),
                  shape: BoxShape.circle,
                ),
                child: isSelected
                    ? Icon(Icons.check, size: 16.sp, color: Colors.white)
                    : null,
              ),
            ),
          ],

          // Product Image
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: AppColors
                  .surfaceLight, // White background for image container
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: CachedImage(
                imageUrl: imageUrl,
                width: 70.w,
                height: 50.h,
                fit: BoxFit.contain, // Contain to show full product within
              ),
            ),
          ),

          SizedBox(width: 16.w),

          // Product Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 14.sp,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 12.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '£${price.toStringAsFixed(2)}',
                      style: AppTextStyles.h4.copyWith(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    // Quantity selector
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.surface, // grid/transparent
                      ),
                      child: Row(
                        children: [
                          _buildQtyBtn(
                            Icons.remove,
                            () => onQuantityChanged(quantity - 1),
                          ),
                          SizedBox(width: 12.w),
                          Text(
                            '$quantity',
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          _buildQtyBtn(
                            Icons.add,
                            () => onQuantityChanged(quantity + 1),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQtyBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28.w,
        height: 28.w,
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 16.sp, color: AppColors.textPrimary),
      ),
    );
  }
}
