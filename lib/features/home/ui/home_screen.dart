import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../common/themes/app_colors.dart';
import '../../../common/themes/app_colors.dart';
import '../widgets/home_app_bar.dart';
import '../widgets/home_search_bar.dart';
import '../widgets/home_delivery_badges.dart';
import '../widgets/home_categories.dart';
import '../widgets/flash_sale_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            bottom: 100.h,
          ), // Add bottom padding for nav bar space
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeAppBar(),
              SizedBox(height: 16.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: const HomeSearchBar(),
              ),
              SizedBox(height: 17.h),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: HomeDeliveryBadges(),
              ),
              SizedBox(height: 12.h),
              Container(
                padding: EdgeInsets.symmetric(vertical: 12.h),
                decoration: const BoxDecoration(color: AppColors.surface),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HomeCategories(),
                    SizedBox(height: 24.h),
                    const FlashSaleSection(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
