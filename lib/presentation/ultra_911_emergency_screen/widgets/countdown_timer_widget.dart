import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class CountdownTimerWidget extends StatelessWidget {
  final int seconds;
  final VoidCallback onCancel;
  final AnimationController controller;

  const CountdownTimerWidget({
    super.key,
    required this.seconds,
    required this.onCancel,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 60.w,
      height: 60.w,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Countdown circle progress
          SizedBox(
            width: 60.w,
            height: 60.w,
            child: AnimatedBuilder(
              animation: controller,
              builder: (context, child) {
                return CircularProgressIndicator(
                  value: 1.0 - controller.value,
                  strokeWidth: 8,
                  backgroundColor: AppTheme.borderSubtle,
                  valueColor: AlwaysStoppedAnimation<Color>(AppTheme.accentRed),
                );
              },
            ),
          ),

          // Center content
          Container(
            width: 50.w,
            height: 50.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppTheme.accentRed,
              boxShadow: [
                BoxShadow(
                  color: AppTheme.accentRed.withValues(alpha: 0.4),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  seconds.toString(),
                  style: AppTheme.darkTheme.textTheme.displayMedium?.copyWith(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 1.h),
                Text(
                  "CALLING\nEMERGENCY",
                  style: AppTheme.darkTheme.textTheme.labelMedium?.copyWith(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
