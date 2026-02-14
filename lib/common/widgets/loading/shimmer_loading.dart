import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../themes/app_colors.dart';
import '../../themes/app_dimensions.dart';

/// Shimmer loading effect widget
class ShimmerLoading extends StatelessWidget {
  final double width;
  final double height;
  final BorderRadius? borderRadius;

  const ShimmerLoading({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.surfaceVariant,
      highlightColor: Colors.white,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppColors.surfaceVariant,
          borderRadius:
              borderRadius ?? BorderRadius.circular(AppDimensions.radiusMd),
        ),
      ),
    );
  }
}
