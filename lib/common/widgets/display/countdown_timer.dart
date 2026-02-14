import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../cubits/countdown_cubit.dart' hide VoidCallback;
import '../../themes/app_colors.dart';
import '../../themes/app_text_styles.dart';

/// Countdown timer widget for flash sales — fully BLoC driven
class CountdownTimer extends StatelessWidget {
  final DateTime endTime;
  final VoidCallback? onTimerEnd;
  final Color? backgroundColor;
  final Color? textColor;

  const CountdownTimer({
    super.key,
    required this.endTime,
    this.onTimerEnd,
    this.backgroundColor,
    this.textColor,
  });

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours.remainder(24));
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$hours:$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CountdownCubit(endTime: endTime, onTimerEnd: onTimerEnd),
      child: BlocBuilder<CountdownCubit, Duration>(
        builder: (context, remainingTime) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Text(
              _formatDuration(remainingTime),
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 14.sp,
                color: textColor ?? AppColors.timerText,
                letterSpacing: 0.5,
              ),
            ),
          );
        },
      ),
    );
  }
}
