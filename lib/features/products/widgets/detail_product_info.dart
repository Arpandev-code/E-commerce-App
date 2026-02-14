import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../common/themes/app_colors.dart';
import '../../../common/themes/app_text_styles.dart';
import '../bloc/product_detail_cubit.dart';
import '../data/models/product_model.dart';
import 'detail_review_card.dart';

/// Product info section: title, rating, price, description, reviews
class DetailProductInfo extends StatelessWidget {
  final ProductModel product;

  const DetailProductInfo({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(0, -24.h),
      child: Container(
        padding: EdgeInsets.only(right: 22.w, left: 22.w, top: 22.h),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(32.r),
            topRight: Radius.circular(32.r),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              product.title,
              style: AppTextStyles.h4.copyWith(
                fontWeight: FontWeight.w600,
                height: 1.3,
              ),
            ),

            SizedBox(height: 14.h),

            // Rating row
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.star,
                        size: 16.sp,
                        color: AppColors.secondaryLight,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        product.rating.toStringAsFixed(1),
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        '${product.reviews.length} reviews',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      SizedBox(width: 14.w),
                    ],
                  ),
                ),
                SizedBox(width: 10.w),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 5.h),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.thumb_up,
                        size: 14.sp,
                        color: AppColors.success,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        '${product.discountPercentage.toStringAsFixed(0)}%',
                        style: AppTextStyles.bodySmall.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.textOnPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 14.w),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 5.h),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.comment_outlined,
                        size: 14.sp,
                        color: AppColors.textSecondary,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        '${product.reviews.length}',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 12.h),

            Divider(color: AppColors.border, thickness: 0.7),

            // Price
            Container(
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,

                borderRadius: BorderRadius.circular(8.r),
              ),
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 7.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '£${product.discountedPrice.toStringAsFixed(2)}',
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    'from £${(product.discountedPrice / 12).toStringAsFixed(0)} per month',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  Spacer(),
                  Icon(
                    Icons.info_outline_rounded,
                    size: 20.sp,
                    color: Colors.grey.shade400,
                  ),
                ],
              ),
            ),

            SizedBox(height: 14.h),

            LayoutBuilder(
              builder: (context, constraints) {
                final span = TextSpan(
                  text: product.description,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.6,
                  ),
                );

                final tp = TextPainter(
                  text: span,
                  maxLines: 3,
                  textDirection: TextDirection.ltr,
                );

                tp.layout(maxWidth: constraints.maxWidth);

                if (tp.didExceedMaxLines) {
                  return BlocBuilder<ProductDetailCubit, ProductDetailState>(
                    builder: (context, detailState) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.description,
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.textSecondary,
                              height: 1.6,
                            ),
                            maxLines: detailState.isDescExpanded ? null : 3,
                            overflow: detailState.isDescExpanded
                                ? TextOverflow.visible
                                : TextOverflow.ellipsis,
                          ),
                          GestureDetector(
                            onTap: () => context
                                .read<ProductDetailCubit>()
                                .toggleDescription(),
                            child: Padding(
                              padding: EdgeInsets.only(top: 4.h),
                              child: Text(
                                detailState.isDescExpanded
                                    ? 'Show less'
                                    : 'Read more',
                                style: AppTextStyles.bodyMedium.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                } else {
                  return Text(
                    product.description,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                      height: 1.6,
                    ),
                  );
                }
              },
            ),
            // Divider(color: AppColors.divider),
            // SizedBox(height: 12.h),

            // Reviews section
            // if (product.reviews.isNotEmpty) ...[
            //   Text(
            //     'Reviews (${product.reviews.length})',
            //     style: AppTextStyles.h6,
            //   ),
            //   SizedBox(height: 12.h),
            //   ...product.reviews
            //       .take(3)
            //       .map((review) => ReviewCard(review: review)),
            // ],
          ],
        ),
      ),
    );
  }
}
