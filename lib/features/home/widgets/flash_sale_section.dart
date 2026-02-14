import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../common/themes/app_colors.dart';
import '../../../common/themes/app_text_styles.dart';
import '../../../common/themes/app_dimensions.dart';
import '../../../common/widgets/display/countdown_timer.dart';
import '../../../common/widgets/cards/product_card.dart';
import '../../../common/widgets/loading/product_shimmer.dart';
import '../../../common/widgets/error/error_widget.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';
import '../../products/bloc/products_bloc.dart';

/// Flash sale section with countdown timer, shimmer loading, and product cards
class FlashSaleSection extends StatelessWidget {
  const FlashSaleSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: [
              Text('Flash Sale', style: AppTextStyles.h5),
              SizedBox(width: 10.w),
              CountdownTimer(
                endTime: DateTime.now().add(
                  const Duration(hours: 2, minutes: 9, seconds: 34),
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => Get.toNamed(AppRoutes.productList),
                child: Row(
                  children: [
                    Text(
                      'See all',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Container(
                      padding: EdgeInsets.all(1.r),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceLight,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Icon(
                        Icons.chevron_right,
                        size: 16.sp,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        BlocBuilder<ProductsBloc, ProductsState>(
          builder: (context, state) {
            if (state is ProductsLoadingState) {
              return SizedBox(
                height: AppDimensions.productCardHeight + 20.h,
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  scrollDirection: Axis.horizontal,
                  itemCount: 4,
                  separatorBuilder: (_, __) => SizedBox(width: 12.w),
                  itemBuilder: (context, index) => const ProductShimmer(),
                ),
              );
            }

            if (state is ProductsLoadedState) {
              final products = state.products.take(10).toList();
              return SizedBox(
                height: AppDimensions.productCardHeight + 20.h,
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  scrollDirection: Axis.horizontal,
                  itemCount: products.length,
                  separatorBuilder: (_, __) => SizedBox(width: 1.w),
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return ProductCard(
                      imageUrl: product.thumbnail,
                      title: product.title,
                      price: product.discountedPrice,
                      oldPrice: product.price,
                      discountPercentage: product.discountPercentage,
                      onTap: () {
                        Get.toNamed(
                          AppRoutes.productDetail,
                          arguments: product,
                        );
                      },
                      onFavoriteToggle: () {},
                      isFavorite: false,
                    );
                  },
                ),
              );
            }

            if (state is ProductsErrorState) {
              return ErrorDisplayWidget(
                message: 'Failed to load products',
                onRetry: () => context.read<ProductsBloc>().add(
                  ProductsInitialFetchEvent(),
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}
