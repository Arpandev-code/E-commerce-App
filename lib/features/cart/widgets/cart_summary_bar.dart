import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../common/themes/app_colors.dart';
import '../../../common/themes/app_text_styles.dart';
import '../../../common/widgets/buttons/primary_button.dart';

/// Bottom summary bar with subtotal, shipping, total, and checkout button
class CartSummaryBar extends StatelessWidget {
  final double totalAmount;

  const CartSummaryBar({super.key, required this.totalAmount});

  @override
  Widget build(BuildContext context) {
    const shipping = 0.00;
    final total = totalAmount + shipping;

    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildPriceRow('Subtotal', totalAmount),
            SizedBox(height: 8.h),
            _buildPriceRow('Shipping', shipping, isFree: true),
            Divider(height: 24.h, color: AppColors.divider),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total', style: AppTextStyles.h5),
                Text(
                  '£${total.toStringAsFixed(2)}',
                  style: AppTextStyles.h5.copyWith(color: AppColors.primary),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            PrimaryButton(onPressed: () {}, text: 'Checkout'),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceRow(String label, double amount, {bool isFree = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          isFree && amount == 0 ? 'FREE' : '£${amount.toStringAsFixed(2)}',
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w600,
            color: isFree && amount == 0
                ? AppColors.success
                : AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
