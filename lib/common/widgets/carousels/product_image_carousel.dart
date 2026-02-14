import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../cubits/carousel_cubit.dart';
import '../../themes/app_colors.dart';
import '../images/cached_image.dart';

/// Product image carousel widget using PageView — fully BLoC driven
class ProductImageCarousel extends StatelessWidget {
  final List<String> imageUrls;
  final double? height;
  final bool autoPlay;

  const ProductImageCarousel({
    super.key,
    required this.imageUrls,
    this.height,
    this.autoPlay = false,
  });

  @override
  Widget build(BuildContext context) {
    if (imageUrls.isEmpty) {
      return Container(
        height: height ?? 300.h,
        color: AppColors.surfaceDark,
        child: const Center(child: Icon(Icons.image_not_supported, size: 48)),
      );
    }

    return BlocProvider(
      create: (_) => CarouselCubit(),
      child: _CarouselBody(imageUrls: imageUrls, height: height),
    );
  }
}

class _CarouselBody extends StatelessWidget {
  final List<String> imageUrls;
  final double? height;

  const _CarouselBody({required this.imageUrls, this.height});

  @override
  Widget build(BuildContext context) {
    final pageController = PageController();
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        SizedBox(
          height: height ?? 300.h,
          child: PageView.builder(
            controller: pageController,
            itemCount: imageUrls.length,
            onPageChanged: (index) {
              context.read<CarouselCubit>().changePage(index);
            },
            itemBuilder: (context, index) {
              return CachedImage(
                imageUrl: imageUrls[index],
                width: double.infinity,
                height: height ?? 300.h,
                fit: BoxFit.cover,
              );
            },
          ),
        ),
        if (imageUrls.length > 1)
          Positioned(
            bottom: 16.h,
            child: BlocBuilder<CarouselCubit, int>(
              builder: (context, currentIndex) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    imageUrls.length,
                    (index) => Container(
                      width: 8.w,
                      height: 8.w,
                      margin: EdgeInsets.symmetric(horizontal: 3.w),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: currentIndex == index
                            ? AppColors.primary
                            : Colors.white.withOpacity(0.5),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}
