import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../common/themes/app_colors.dart';
import '../../../common/themes/app_text_styles.dart';
import '../../../common/themes/app_dimensions.dart';
import '../bloc/products_bloc.dart';

/// Shows the sort bottom sheet for product list
void showProductSortSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.surface,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppDimensions.radiusLg),
      ),
    ),
    builder: (sheetContext) {
      return BlocBuilder<ProductsBloc, ProductsState>(
        bloc: context.read<ProductsBloc>(),
        builder: (_, state) {
          final currentSort = state is ProductsLoadedState
              ? state.currentSort
              : '';
          return Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Sort by', style: AppTextStyles.h5),
                SizedBox(height: 16.h),
                _buildSortOption(
                  context,
                  'Newest first',
                  '',
                  currentSort == '',
                ),
                _buildSortOption(
                  context,
                  'Price: Low to High',
                  'price_asc',
                  currentSort == 'price_asc',
                ),
                _buildSortOption(
                  context,
                  'Price: High to Low',
                  'price_desc',
                  currentSort == 'price_desc',
                ),
                _buildSortOption(
                  context,
                  'Rating',
                  'rating',
                  currentSort == 'rating',
                ),
                _buildSortOption(
                  context,
                  'Discount',
                  'discount',
                  currentSort == 'discount',
                ),
                SizedBox(height: 24.h),
              ],
            ),
          );
        },
      );
    },
  );
}

Widget _buildSortOption(
  BuildContext context,
  String label,
  String sortValue,
  bool isSelected,
) {
  return ListTile(
    contentPadding: EdgeInsets.zero,
    title: Text(
      label,
      style: AppTextStyles.bodyLarge.copyWith(
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        color: isSelected ? AppColors.primary : AppColors.textPrimary,
      ),
    ),
    trailing: isSelected ? Icon(Icons.check, color: AppColors.primary) : null,
    onTap: () {
      context.read<ProductsBloc>().add(ProductsSortEvent(sortBy: sortValue));
      Get.back();
    },
  );
}
