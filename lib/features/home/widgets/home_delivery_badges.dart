import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../common/themes/app_text_styles.dart';

class HomeDeliveryBadges extends StatelessWidget {
  const HomeDeliveryBadges({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: const Color(0xFFB8E6DD), // Light turquoise/mint from design
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          // Delivery icon
          Icon(
            Icons.local_shipping_outlined,
            size: 20.sp,
            color: const Color(0xFF2D9CDB),
          ),
          SizedBox(width: 8.w),

          // Delivery text
          Text(
            'Delivery',
            style: AppTextStyles.bodySmall.copyWith(
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF1A1A1A),
            ),
          ),
          SizedBox(width: 6.w),

          // Days badge
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Text(
              '1-2 Days',
              style: AppTextStyles.caption.copyWith(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1A1A1A),
              ),
            ),
          ),

          SizedBox(width: 20.w),

          // Discount text
          Text(
            '50% cheaper',
            style: AppTextStyles.bodySmall.copyWith(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF1A1A1A),
            ),
          ),

          const Spacer(),

          // Decorative arrow icon
          Icon(
            Icons.double_arrow,
            size: 28.sp,
            color: const Color(0xFF4FB3D9).withOpacity(0.5),
          ),
        ],
      ),
    );
  }
}
