import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../common/themes/app_colors.dart';
import '../../../common/themes/app_text_styles.dart';
import '../../../common/themes/app_dimensions.dart';
import '../bloc/products_bloc.dart';

/// Shows the filters bottom sheet for product list
void showProductFilterSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.surface,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppDimensions.radiusLg),
      ),
    ),
    builder: (sheetContext) {
      return BlocBuilder<ProductsBloc, ProductsState>(
        bloc: context.read<ProductsBloc>(),
        builder: (_, state) {
          final currentCategory = state is ProductsLoadedState
              ? state.currentCategory
              : null;

          return DraggableScrollableSheet(
            initialChildSize: 0.7,
            minChildSize: 0.5,
            maxChildSize: 0.9,
            expand: false,
            builder: (_, scrollController) {
              return Padding(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Filters', style: AppTextStyles.h5),
                        TextButton(
                          onPressed: () {
                            context.read<ProductsBloc>().add(
                              ProductsFilterByCategoryEvent(category: null),
                            );
                            Navigator.pop(context);
                          },
                          child: Text(
                            'Clear all',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    Expanded(
                      child: ListView(
                        controller: scrollController,
                        children: [
                          Text('Category', style: AppTextStyles.h6),
                          SizedBox(height: 8.h),
                          Wrap(
                            spacing: 8.w,
                            runSpacing: 8.h,
                            children:
                                [
                                      'beauty',
                                      'fragrances',
                                      'furniture',
                                      'groceries',
                                      'smartphones',
                                      'laptops',
                                    ]
                                    .map(
                                      (label) => FilterChip(
                                        label: Text(label),
                                        selected: currentCategory == label,
                                        onSelected: (_) {
                                          context.read<ProductsBloc>().add(
                                            ProductsFilterByCategoryEvent(
                                              category: label,
                                            ),
                                          );
                                          Get.back();
                                        },
                                        selectedColor: AppColors.primary
                                            .withOpacity(0.2),
                                        checkmarkColor: AppColors.primary,
                                      ),
                                    )
                                    .toList(),
                          ),
                          SizedBox(height: 24.h),
                          Text('Price Range', style: AppTextStyles.h6),
                          SizedBox(height: 8.h),
                          RangeSlider(
                            values: const RangeValues(0, 1000),
                            min: 0,
                            max: 2000,
                            activeColor: AppColors.primary,
                            onChanged: (_) {},
                          ),
                          SizedBox(height: 24.h),
                          Text('Rating', style: AppTextStyles.h6),
                          SizedBox(height: 8.h),
                          Wrap(
                            spacing: 8.w,
                            runSpacing: 8.h,
                            children: ['4+ ⭐', '3+ ⭐', '2+ ⭐']
                                .map(
                                  (label) => FilterChip(
                                    label: Text(label),
                                    onSelected: (_) {},
                                    selectedColor: AppColors.primary
                                        .withOpacity(0.2),
                                    checkmarkColor: AppColors.primary,
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      );
    },
  );
}
