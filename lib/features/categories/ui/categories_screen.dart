import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../common/themes/app_colors.dart';
import '../../../common/themes/app_text_styles.dart';
import '../../products/ui/product_list_screen.dart';
import '../bloc/categories_bloc.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CategoriesBloc()..add(FetchCategoriesEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: Text('Categories', style: AppTextStyles.h3),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        backgroundColor: AppColors.background,
        body: BlocBuilder<CategoriesBloc, CategoriesState>(
          builder: (context, state) {
            if (state is CategoriesLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CategoriesLoaded) {
              return GridView.builder(
                padding: EdgeInsets.all(16.w),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16.w,
                  mainAxisSpacing: 16.h,
                  childAspectRatio: 1.1,
                ),
                itemCount: state.categories.length,
                itemBuilder: (context, index) {
                  final category = state.categories[index];
                  return _CategoryCard(
                    categoryName: category,
                    onTap: () {
                      // Navigate to product list filtered by category using GetX routing argument or parameters
                      // Assuming ProductListScreen handles a category string argument
                      // If not, we might need to adjust routing logic.
                      // For now, let's navigate to product list.
                      // Ideally we'd pass ?category=categoryName in parameters
                      // or arguments.
                      // Get.toNamed(AppRoutes.productList, arguments: {'category': category});
                    },
                  );
                },
              );
            } else if (state is CategoriesError) {
              return Center(child: Text('Error: ${state.message}'));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String categoryName;
  final VoidCallback onTap;

  const _CategoryCard({required this.categoryName, required this.onTap});

  IconData _getIconForCategory(String category) {
    final lower = category.toLowerCase();
    if (lower.contains('phone')) return Icons.phone_android;
    if (lower.contains('laptop')) return Icons.laptop_mac;
    if (lower.contains('fragrance')) return Icons.local_florist;
    if (lower.contains('skincare')) return Icons.face;
    if (lower.contains('grocer')) return Icons.local_grocery_store;
    if (lower.contains('decoration')) return Icons.chair;
    return Icons.category;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowLight,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _getIconForCategory(categoryName),
                size: 32.sp,
                color: AppColors.primaryDark,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              categoryName.capitalizeFirst ?? categoryName,
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
