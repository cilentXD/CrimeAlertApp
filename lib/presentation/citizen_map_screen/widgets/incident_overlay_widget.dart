import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class IncidentOverlayWidget extends StatelessWidget {
  final Map<String, dynamic> incident;
  final VoidCallback onClose;

  const IncidentOverlayWidget({
    super.key,
    required this.incident,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.h,
      decoration: BoxDecoration(
        color: AppTheme.darkTheme.colorScheme.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 16,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            width: 12.w,
            height: 0.5.h,
            margin: EdgeInsets.symmetric(vertical: 1.h),
            decoration: BoxDecoration(
              color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(2.w),
                  decoration: BoxDecoration(
                    color: _getSeverityColor(incident['severity']),
                    shape: BoxShape.circle,
                  ),
                  child: CustomIconWidget(
                    iconName: _getIncidentIcon(incident['type']),
                    size: 24,
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        incident['title'],
                        style: AppTheme.darkTheme.textTheme.titleLarge,
                      ),
                      Text(
                        incident['location'],
                        style:
                            AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                          color:
                              AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onClose,
                  icon: CustomIconWidget(
                    iconName: 'close',
                    size: 24,
                    color: AppTheme.darkTheme.colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 2.h),

          // Content
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Description',
                    style: AppTheme.darkTheme.textTheme.titleMedium,
                  ),
                  SizedBox(height: 1.h),
                  Text(
                    incident['description'],
                    style: AppTheme.darkTheme.textTheme.bodyMedium,
                  ),
                  SizedBox(height: 2.h),

                  // Stats
                  Row(
                    children: [
                      _buildStatItem('Reports', incident['reports'].toString()),
                      SizedBox(width: 6.w),
                      _buildStatItem('Status', incident['status']),
                      SizedBox(width: 6.w),
                      _buildStatItem('Time', incident['timestamp']),
                    ],
                  ),

                  Spacer(),

                  // Action buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            // Handle directions
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CustomIconWidget(
                                iconName: 'directions',
                                size: 20,
                                color: AppTheme.darkTheme.colorScheme.primary,
                              ),
                              SizedBox(width: 2.w),
                              Text('Directions'),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            // Handle report confirmation
                          },
                          child: Wrap(
                            spacing: 2.w,
                            alignment: WrapAlignment.center,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              CustomIconWidget(
                                iconName: 'report',
                                size: 20,
                                color: Colors.white,
                              ),
                              Text('Confirm Report'),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
            color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
          ),
        ),
        SizedBox(height: 0.5.h),
        Text(
          value,
          style: AppTheme.darkTheme.textTheme.titleSmall,
        ),
      ],
    );
  }

  Color _getSeverityColor(String severity) {
    switch (severity) {
      case 'high':
        return AppTheme.darkTheme.colorScheme.error;
      case 'medium':
        return AppTheme.darkTheme.colorScheme.tertiary;
      case 'low':
        return AppTheme.successGreen;
      default:
        return AppTheme.darkTheme.colorScheme.onSurfaceVariant;
    }
  }

  String _getIncidentIcon(String type) {
    switch (type) {
      case 'traffic':
        return 'traffic';
      case 'accident':
        return 'warning';
      case 'safety':
        return 'security';
      default:
        return 'info';
    }
  }
}
