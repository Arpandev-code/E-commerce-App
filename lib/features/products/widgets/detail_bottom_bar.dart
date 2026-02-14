import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../common/themes/app_colors.dart';
import '../../../common/themes/app_text_styles.dart';
import '../../../common/themes/app_dimensions.dart';
import '../../../common/widgets/buttons/primary_button.dart';
import '../../cart/bloc/cart_bloc.dart';
import '../data/models/product_model.dart';

/// Bottom bar for product detail screen with Add to Cart button and delivery date
class DetailBottomBar extends StatelessWidget {
  final ProductModel product;

  const DetailBottomBar({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 16.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PrimaryButton(
            textColor: AppColors.textPrimary,
            text: 'Add to cart',
            onPressed: () {
              context.read<CartBloc>().add(CartAddEvent(product: product));
            },
            backgroundColor: AppColors.primary,
            height: 50.h,
          ),
          SizedBox(height: 15.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.local_shipping_outlined,
                size: 16.sp,
                color: AppColors.textPrimary,
              ),
              SizedBox(width: 6.w),
              Text(
                'Delivery on 19 February',
                style: AppTextStyles.bodySmall.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
