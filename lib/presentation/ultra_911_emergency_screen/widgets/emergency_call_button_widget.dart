import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class EmergencyCallButtonWidget extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isActive;
  final AnimationController pulseController;
  final bool isSilentMode;

  const EmergencyCallButtonWidget({
    super.key,
    required this.onPressed,
    required this.isActive,
    required this.pulseController,
    required this.isSilentMode,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: pulseController,
      builder: (context, child) {
        return Transform.scale(
          scale: isActive ? 1.0 + (pulseController.value * 0.1) : 1.0,
          child: GestureDetector(
            onTap: () {
              HapticFeedback.heavyImpact();
              onPressed();
            },
            child: Container(
              width: 60.w,
              height: 60.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.accentRed,
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.accentRed.withValues(alpha: 0.4),
                    blurRadius: isActive ? 20 : 10,
                    spreadRadius: isActive ? 5 : 2,
                  ),
                ],
                border: Border.all(
                  color: AppTheme.textPrimary,
                  width: 3,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomIconWidget(
                    iconName: isSilentMode ? 'vibration' : 'phone',
                    color: AppTheme.textPrimary,
                    size: 48,
                  ),
                  SizedBox(height: 1.h),
                  Text(
                    isSilentMode ? "SILENT\nALARM" : "EMERGENCY\nCALL",
                    style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                      color: AppTheme.textPrimary,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
