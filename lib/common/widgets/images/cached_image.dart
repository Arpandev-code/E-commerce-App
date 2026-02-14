import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../themes/app_colors.dart';
import '../loading/shimmer_loading.dart';

/// Cached network image wrapper
class CachedImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  const CachedImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        width: width,
        height: height,
        fit: fit,
        placeholder: (context, url) => ShimmerLoading(
          width: width ?? double.infinity,
          height: height ?? 200,
        ),
        errorWidget: (context, url, error) => Container(
          width: width,
          height: height,
          color: AppColors.surfaceLight,
          child: Icon(
            Icons.image_not_supported,
            color: AppColors.iconSecondary,
            size: 48,
          ),
        ),
      ),
    );
  }
}
