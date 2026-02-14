import 'package:carousel_slider/carousel_slider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../common/themes/app_colors.dart';
import '../../../common/cubits/carousel_cubit.dart';
import '../../../common/widgets/images/cached_image.dart';
import '../data/models/product_model.dart';

/// Image gallery section with CarouselSlider, back/share buttons, and animated page dots
class DetailImageGallery extends StatelessWidget {
  final ProductModel product;

  const DetailImageGallery({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final images = product.images.isNotEmpty
        ? product.images
        : [product.thumbnail];

    return Stack(
      children: [
        Container(
          padding: EdgeInsets.only(top: 22.h),
          height: 380.h,
          color: AppColors.surfaceLight,
          child: CarouselSlider.builder(
            itemCount: images.length,
            options: CarouselOptions(
              height: 240.h,
              viewportFraction: 1.0,
              enableInfiniteScroll: images.length > 1,
              autoPlay: images.length > 1,
              onPageChanged: (index, reason) {
                context.read<CarouselCubit>().changePage(index);
              },
            ),
            itemBuilder: (context, index, realIndex) {
              return CachedImage(
                imageUrl: images[index],
                width: double.infinity,
                height: 350.h,
                fit: BoxFit.contain,
              );
            },
          ),
        ),

        // Back button
        Positioned(
          top: MediaQuery.of(context).padding.top + 8.h,
          left: 12.w,
          child: GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(Icons.arrow_back, size: 20.sp),
            ),
          ),
        ),

        // Share button
        Positioned(
          top: MediaQuery.of(context).padding.top + 8.h,
          right: 12.w,
          child: Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(Icons.share_outlined, size: 20.sp),
          ),
        ),

        // Page dots
        if (images.length > 1)
          Positioned(
            bottom: 35.h,
            left: 0,
            right: 0,
            child: Center(
              child: BlocBuilder<CarouselCubit, int>(
                builder: (context, currentImageIndex) {
                  return AnimatedSmoothIndicator(
                    activeIndex: currentImageIndex,
                    count: images.length,
                    effect: WormEffect(
                      dotHeight: 8.w,
                      dotWidth: 8.w,
                      activeDotColor: AppColors.textPrimary,
                      dotColor: AppColors.border,
                      spacing: 8.w,
                    ),
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}
