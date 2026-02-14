import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../themes/app_colors.dart';
import '../../themes/app_text_styles.dart';
import '../../themes/app_shadows.dart';
import '../../themes/app_dimensions.dart';
import '../images/cached_image.dart';

/// Product card widget for displaying product in grid/list
class ProductCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final double price;
  final double? oldPrice;
  final double? discountPercentage;
  final VoidCallback onTap;
  final VoidCallback? onFavoriteToggle;
  final bool isFavorite;

  const ProductCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.price,
    this.oldPrice,
    this.discountPercentage,
    required this.onTap,
    this.onFavoriteToggle,
    this.isFavorite = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        padding: EdgeInsets.all(AppDimensions.spacingSm),
        width: AppDimensions.productCardWidth,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image with Favorite Button
            Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.surfaceLight,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                  ),
                  child: CachedImage(
                    imageUrl: imageUrl,
                    width: double.infinity,
                    height: AppDimensions.productImageHeight,
                    fit: BoxFit.cover,
                  ),
                ),
                // Favorite Button
                if (onFavoriteToggle != null)
                  Positioned(
                    top: 8.h,
                    right: 8.w,
                    child: GestureDetector(
                      onTap: onFavoriteToggle,
                      child: Container(
                        padding: EdgeInsets.all(6.w),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: AppShadows.soft,
                        ),
                        child: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          size: 18.sp,
                          color: isFavorite
                              ? AppColors.error
                              : AppColors.iconSecondary,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            // Product Details
            Padding(
              padding: EdgeInsets.only(top: 8.h, right: 4.w, left: 4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    title,
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: FontWeight.w600,
                      height: 1.2,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 6.h),
                  // Price
                  Row(
                    children: [
                      Text(
                        '£${price.toStringAsFixed(2)}',
                        style: AppTextStyles.price.copyWith(fontSize: 16.sp),
                      ),
                      if (oldPrice != null) ...[
                        SizedBox(width: 6.w),
                        Text(
                          '£${oldPrice!.toStringAsFixed(2)}',
                          style: AppTextStyles.priceOld.copyWith(
                            fontSize: 12.sp,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
