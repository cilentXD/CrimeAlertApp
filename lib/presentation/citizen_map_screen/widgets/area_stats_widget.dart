import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class AreaStatsWidget extends StatelessWidget {
  final int totalIncidents;
  final int activeIncidents;
  final double safetyScore;
  final VoidCallback onDismiss;

  const AreaStatsWidget({
    super.key,
    required this.totalIncidents,
    required this.activeIncidents,
    required this.safetyScore,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.surfaceDark.withAlpha(242),
        borderRadius: BorderRadius.circular(3.w),
        border: Border.all(
          color: AppTheme.borderDark,
          width: 0.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowDark,
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.keyboard_arrow_down,
            color: AppTheme.textSecondaryDark,
            size: 6.w,
          ),
          SizedBox(height: 1.w),
          Text(
            'In this area',
            style: TextStyle(
              color: AppTheme.textSecondaryDark,
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 4.w),


          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  label: 'Offenders',
                  value: totalIncidents.toString(),
                  icon: Icons.person_outline,
                  color: AppTheme.textSecondaryDark,
                ),
              ),
              Container(
                width: 0.5,
                height: 12.w,
                color: AppTheme.borderDark,
              ),
              Expanded(
                child: _buildStatItem(
                  label: 'Active Now',
                  value: activeIncidents.toString(),
                  icon: Icons.emergency,
                  color: AppTheme.accentDark,
                ),
              ),
              Container(
                width: 0.5,
                height: 12.w,
                color: AppTheme.borderDark,
              ),
              Expanded(
                child: _buildStatItem(
                  label: 'Safety Score',
                  value: '${safetyScore.toStringAsFixed(1)}/10',
                  icon: Icons.shield_outlined,
                  color: _getSafetyScoreColor(safetyScore),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          color: color,
          size: 8.w,
        ),
        SizedBox(height: 2.w),
        Text(
          value,
          style: TextStyle(
            color: AppTheme.textPrimaryDark,
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 1.w),
        Text(
          label,
          style: TextStyle(
            color: AppTheme.textSecondaryDark,
            fontSize: 10.sp,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Color _getSafetyScoreColor(double score) {
    if (score >= 8.0) {
      return AppTheme.successDark;
    } else if (score >= 6.0) {
      return AppTheme.warningDark;
    } else {
      return AppTheme.accentDark;
    }
  }
}
