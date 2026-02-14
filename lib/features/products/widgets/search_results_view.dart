import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../common/themes/app_colors.dart';
import '../../../common/themes/app_text_styles.dart';
import '../../../common/themes/app_dimensions.dart';
import '../../../common/widgets/cards/product_card.dart';
import '../data/models/product_model.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';

/// Search results grid view with result count header
class SearchResultsView extends StatelessWidget {
  final List<ProductModel> results;
  final int total;

  const SearchResultsView({
    super.key,
    required this.results,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: AppColors.surface,
            border: Border(bottom: BorderSide(color: AppColors.border)),
          ),
          child: Row(
            children: [
              Text(
                '$total results',
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: EdgeInsets.all(16.w),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
              childAspectRatio: AppDimensions.productGridAspectRatio,
            ),
            itemCount: results.length,
            itemBuilder: (context, index) {
              final product = results[index];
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
        ),
      ],
    );
  }
}
