import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class EmergencyPriorityWidget extends StatelessWidget {
  final double priority;
  final Function(double) onPriorityChanged;

  const EmergencyPriorityWidget({
    super.key,
    required this.priority,
    required this.onPriorityChanged,
  });

  String _getPriorityLabel(double value) {
    if (value <= 1) return 'Low';
    if (value <= 2) return 'Medium';
    if (value <= 3) return 'High';
    if (value <= 4) return 'Critical';
    return 'Emergency';
  }

  Color _getPriorityColor(double value) {
    if (value <= 1) return AppTheme.successGreen;
    if (value <= 2) return AppTheme.infoBlue;
    if (value <= 3) return AppTheme.warningAmber;
    if (value <= 4) return Color(0xFFFF8A65);
    return AppTheme.accentRed;
  }

  String _getPriorityDescription(double value) {
    if (value <= 1) return 'Non-urgent incident, routine response';
    if (value <= 2) return 'Standard incident, normal response time';
    if (value <= 3) return 'Urgent incident, priority response';
    if (value <= 4) return 'Critical incident, immediate attention';
    return 'Emergency situation, fastest response';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.darkTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.borderSubtle,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: 'priority_high',
                color: _getPriorityColor(priority),
                size: 20,
              ),
              SizedBox(width: 2.w),
              Text(
                'Emergency Priority',
                style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 3.h),
          Row(
            children: [
              Text(
                'Low',
                style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.textSecondary,
                ),
              ),
              Expanded(
                child: SliderTheme(
                  data: SliderThemeData(
                    activeTrackColor: _getPriorityColor(priority),
                    thumbColor: _getPriorityColor(priority),
                    overlayColor:
                        _getPriorityColor(priority).withValues(alpha: 0.2),
                    inactiveTrackColor: AppTheme.borderSubtle,
                    trackHeight: 0.8.h,
                    thumbShape: RoundSliderThumbShape(enabledThumbRadius: 2.w),
                    overlayShape: RoundSliderOverlayShape(overlayRadius: 4.w),
                  ),
                  child: Slider(
                    value: priority,
                    min: 1,
                    max: 5,
                    divisions: 4,
                    onChanged: onPriorityChanged,
                  ),
                ),
              ),
              Text(
                'Emergency',
                style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(3.w),
            decoration: BoxDecoration(
              color: _getPriorityColor(priority).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: _getPriorityColor(priority).withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 2.w, vertical: 0.5.h),
                      decoration: BoxDecoration(
                        color: _getPriorityColor(priority),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        _getPriorityLabel(priority).toUpperCase(),
                        style:
                            AppTheme.darkTheme.textTheme.labelSmall?.copyWith(
                          color: AppTheme.textPrimary,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 1.h),
                Text(
                  _getPriorityDescription(priority),
                  style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                    color: _getPriorityColor(priority),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 2.h),
          Row(
            children: [
              CustomIconWidget(
                iconName: 'info_outline',
                color: AppTheme.textSecondary,
                size: 16,
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: Text(
                  'Higher priority incidents are distributed to more users and authorities',
                  style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
