import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../themes/app_text_styles.dart';

/// Price display widget with optional old price and discount
class PriceDisplay extends StatelessWidget {
  final double price;
  final double? oldPrice;
  final String currencySymbol;
  final double? fontSize;
  final FontWeight? fontWeight;

  const PriceDisplay({
    super.key,
    required this.price,
    this.oldPrice,
    this.currencySymbol = '£',
    this.fontSize,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          '$currencySymbol${price.toStringAsFixed(2)}',
          style: AppTextStyles.price.copyWith(
            fontSize: fontSize?.sp ?? 18.sp,
            fontWeight: fontWeight ?? FontWeight.bold,
          ),
        ),
        if (oldPrice != null && oldPrice! > price) ...[
          SizedBox(width: 8.w),
          Text(
            '$currencySymbol${oldPrice!.toStringAsFixed(2)}',
            style: AppTextStyles.priceOld.copyWith(
              fontSize: (fontSize != null ? fontSize! * 0.75 : 12).sp,
            ),
          ),
        ],
      ],
    );
  }
}
