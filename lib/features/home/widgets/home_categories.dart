import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';
import '../../../common/themes/app_colors.dart';
import '../../../common/themes/app_text_styles.dart';
import '../bloc/category_cubit.dart';

class HomeCategories extends StatelessWidget {
  const HomeCategories({super.key});

  static const List<Map<String, dynamic>> _categories = [
    {'icon': Icons.phone_android, 'label': 'Phones'},
    {'icon': Icons.videogame_asset, 'label': 'Consoles'},
    {'icon': Icons.laptop_mac, 'label': 'Laptops'},
    {'icon': Icons.camera_alt_outlined, 'label': 'Cameras'},
    {'icon': Icons.headphones, 'label': 'Audio'},
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CategoryCubit(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Categories', style: AppTextStyles.h5),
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

          SizedBox(height: 14.h),

          // Category icons horizontal list
          SizedBox(
            height: 95.h,
            child: BlocBuilder<CategoryCubit, int>(
              builder: (context, selectedIndex) {
                return ListView.separated(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  separatorBuilder: (_, __) => SizedBox(width: 16.w),
                  itemBuilder: (context, index) {
                    final category = _categories[index];
                    final isSelected = selectedIndex == index;

                    return GestureDetector(
                      onTap: () {
                        context.read<CategoryCubit>().selectCategory(index);
                      },
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 64.w,
                            height: 64.w,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primary
                                  : const Color(0xFFF2F2F2),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              category['icon'] as IconData,
                              size: 28.sp,
                              color: isSelected
                                  ? AppColors.textOnPrimary
                                  : AppColors.textPrimary,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            category['label'] as String,
                            style: AppTextStyles.bodySmall.copyWith(
                              fontSize: 12.sp,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color: isSelected
                                  ? AppColors.textPrimary
                                  : AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
