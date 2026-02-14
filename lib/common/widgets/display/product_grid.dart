import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../cards/product_card.dart';
import '../../themes/app_dimensions.dart';
import '../../../features/products/data/models/product_model.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';

/// Reusable 2-column product grid with pagination support
class ProductGrid extends StatelessWidget {
  final List<ProductModel> products;
  final bool isLoadingMore;
  final VoidCallback? onLoadMore;
  final Widget? shimmerCard;

  const ProductGrid({
    super.key,
    required this.products,
    this.isLoadingMore = false,
    this.onLoadMore,
    this.shimmerCard,
  });

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (scrollInfo) {
        if (onLoadMore != null &&
            scrollInfo.metrics.pixels >=
                scrollInfo.metrics.maxScrollExtent - 200) {
          onLoadMore!();
        }
        return false;
      },
      child: GridView.builder(
        padding: EdgeInsets.all(16.w),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12.w,
          mainAxisSpacing: 12.h,
          childAspectRatio: AppDimensions.productGridAspectRatio,
        ),
        itemCount: products.length + (isLoadingMore ? 2 : 0),
        itemBuilder: (context, index) {
          if (index >= products.length) {
            return shimmerCard ?? const SizedBox.shrink();
          }
          final product = products[index];
          return ProductCard(
            imageUrl: product.thumbnail,
            title: product.title,
            price: product.discountedPrice,
            oldPrice: product.price,
            discountPercentage: product.discountPercentage,
            onTap: () {
              Get.toNamed(AppRoutes.productDetail, arguments: product);
            },
            onFavoriteToggle: () {},
            isFavorite: false,
          );
        },
      ),
    );
  }
}
