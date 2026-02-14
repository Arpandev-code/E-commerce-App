import 'package:flutter/material.dart';
import '../../themes/app_colors.dart';
import '../../themes/app_dimensions.dart';
import 'shimmer_loading.dart';

/// Product card shimmer loader
class ProductShimmer extends StatelessWidget {
  const ProductShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppDimensions.productCardWidth,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShimmerLoading(
            width: double.infinity,
            height: AppDimensions.productImageHeight,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(AppDimensions.radiusMd),
              topRight: Radius.circular(AppDimensions.radiusMd),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(AppDimensions.spacingSm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerLoading(width: double.infinity, height: 16),
                SizedBox(height: AppDimensions.spacingXs),
                ShimmerLoading(width: 80, height: 14),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
