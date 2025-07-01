import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class CameraControlsWidget extends StatelessWidget {
  final bool isFrontCamera;
  final bool isFlashOn;
  final VoidCallback onToggleCamera;
  final VoidCallback onToggleFlash;

  const CameraControlsWidget({
    super.key,
    required this.isFrontCamera,
    required this.isFlashOn,
    required this.onToggleCamera,
    required this.onToggleFlash,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Camera Toggle Button
        GestureDetector(
          onTap: onToggleCamera,
          child: Container(
            width: 12.w,
            height: 6.h,
            decoration: BoxDecoration(
              color: AppTheme.primaryDark.withValues(alpha: 0.8),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: AppTheme.borderSubtle,
                width: 1,
              ),
            ),
            child: Center(
              child: CustomIconWidget(
                iconName: isFrontCamera ? 'camera_front' : 'camera_rear',
                size: 20.sp,
                color: AppTheme.textPrimary,
              ),
            ),
          ),
        ),

        SizedBox(height: 2.h),

        // Flash Toggle Button
        GestureDetector(
          onTap: onToggleFlash,
          child: Container(
            width: 12.w,
            height: 6.h,
            decoration: BoxDecoration(
              color: isFlashOn
                  ? AppTheme.warningAmber.withValues(alpha: 0.8)
                  : AppTheme.primaryDark.withValues(alpha: 0.8),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color:
                    isFlashOn ? AppTheme.warningAmber : AppTheme.borderSubtle,
                width: 1,
              ),
            ),
            child: Center(
              child: CustomIconWidget(
                iconName: isFlashOn ? 'flash_on' : 'flash_off',
                size: 20.sp,
                color: isFlashOn ? AppTheme.primaryDark : AppTheme.textPrimary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
