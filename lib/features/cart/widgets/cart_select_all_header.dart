import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../common/themes/app_colors.dart';
import '../../../common/themes/app_text_styles.dart';
import '../bloc/cart_bloc.dart';

/// Select-all header bar in cart screen
class CartSelectAllHeader extends StatelessWidget {
  final int itemCount;
  final bool allItemsSelected;

  const CartSelectAllHeader({
    super.key,
    required this.itemCount,
    required this.allItemsSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 12.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32.r),
          topRight: Radius.circular(32.r),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              context.read<CartBloc>().add(CartToggleSelectAllEvent());
            },
            child: Container(
              width: 24.w,
              height: 24.w,
              decoration: BoxDecoration(
                color: allItemsSelected
                    ? AppColors.secondaryLight
                    : const Color(0xFFE0E0E0),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.check, size: 16.sp, color: Colors.white),
            ),
          ),
          SizedBox(width: 16.w),
          Text(
            'Select all',
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 16.sp,
            ),
          ),
          const Spacer(),
          Icon(Icons.share_outlined, size: 24.sp, color: AppColors.textPrimary),
          SizedBox(width: 16.w),
          Icon(
            Icons.mode_edit_outlined,
            size: 24.sp,
            color: AppColors.textPrimary,
          ),
        ],
      ),
    );
  }
}
