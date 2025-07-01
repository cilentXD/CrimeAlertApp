import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class AlertPostWidget extends StatelessWidget {
  final Map<String, dynamic> alert;
  final VoidCallback onConfirm;
  final VoidCallback onComment;
  final VoidCallback onShare;
  final VoidCallback onProfile;

  const AlertPostWidget({
    super.key,
    required this.alert,
    required this.onConfirm,
    required this.onComment,
    required this.onShare,
    required this.onProfile,
  });

  @override
  Widget build(BuildContext context) {
    final user = alert['user'];
    final interactions = alert['interactions'];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.darkTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _getPriorityColor(alert['priority']).withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              GestureDetector(
                onTap: onProfile,
                child: CircleAvatar(
                  radius: 20,
                  backgroundImage: NetworkImage(user['avatar']),
                ),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            user['name'],
                            overflow: TextOverflow.ellipsis,
                            style: AppTheme.darkTheme.textTheme.titleMedium
                                ?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        if (user['isVerified'] == true)
                          Padding(
                            padding: EdgeInsets.only(left: 1.w),
                            child: CustomIconWidget(
                              iconName: 'verified',
                              size: 16,
                              color: AppTheme.darkTheme.colorScheme.primary,
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: 0.5.h),
                    Wrap(
                      spacing: 1.w,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        CustomIconWidget(
                          iconName: 'location_on',
                          size: 12,
                          color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                        ),
                        Text(
                          user['location'],
                          style: AppTheme.darkTheme.textTheme.bodySmall,
                        ),
                        Text(
                          ' • ${alert['timestamp']}',
                          style: AppTheme.darkTheme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Priority indicator
              SizedBox(width: 2.w),
              Flexible(
                flex: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                  decoration: BoxDecoration(
                    color: _getPriorityColor(alert['priority']),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    alert['priority'].toString().toUpperCase(),
                    style: AppTheme.darkTheme.textTheme.labelSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                    ),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 2.h),

          // Alert Content
          Text(
            alert['title'],
            style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            alert['description'],
            style: AppTheme.darkTheme.textTheme.bodyMedium,
          ),
          SizedBox(height: 1.h),
          Row(
            children: [
              CustomIconWidget(
                iconName: 'place',
                size: 16,
                color: AppTheme.darkTheme.colorScheme.primary,
              ),
              SizedBox(width: 1.w),
              Expanded(
                child: Text(
                  alert['location'],
                  style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.darkTheme.colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),

          // Media
          if (alert['media'] != null)
            Container(
              margin: EdgeInsets.symmetric(vertical: 2.h),
              height: 20.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(
                  image: NetworkImage(alert['media']),
                  fit: BoxFit.cover,
                ),
              ),
            ),

          // Status indicator
          Container(
            padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
            decoration: BoxDecoration(
              color: _getStatusColor(alert['status']).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: _getStatusColor(alert['status']),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomIconWidget(
                  iconName: _getStatusIcon(alert['status']),
                  size: 16,
                  color: _getStatusColor(alert['status']),
                ),
                SizedBox(width: 2.w),
                Text(
                  'Status: ${alert['status'].toString().toUpperCase()}',
                  style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                    color: _getStatusColor(alert['status']),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 2.h),

          // Interaction stats
          Wrap(
            spacing: 4.w,
            children: [
              Text(
                '${interactions['confirms']} confirms',
                style: AppTheme.darkTheme.textTheme.bodySmall,
              ),
              Text(
                '${interactions['comments']} comments',
                style: AppTheme.darkTheme.textTheme.bodySmall,
              ),
              Text(
                '${interactions['shares']} shares',
                style: AppTheme.darkTheme.textTheme.bodySmall,
              ),
            ],
          ),

          SizedBox(height: 2.h),

          // Action buttons
          Container(
            padding: EdgeInsets.symmetric(vertical: 1.h),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: AppTheme.darkTheme.dividerColor,
                  width: 0.5,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionButton(
                  onTap: onConfirm,
                  icon: 'check_circle',
                  label: 'Confirm',
                  color: AppTheme.successGreen,
                ),
                _buildActionButton(
                  onTap: onComment,
                  icon: 'chat_bubble_outline',
                  label: 'Comment',
                  color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                ),
                _buildActionButton(
                  onTap: onShare,
                  icon: 'share',
                  label: 'Share',
                  color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required VoidCallback onTap,
    required String icon,
    required String label,
    required Color color,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: icon,
              size: 20,
              color: color,
            ),
            SizedBox(width: 2.w),
            Text(
              label,
              style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'critical':
        return Colors.red.shade700;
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

  Color _getStatusColor(String status) {
    switch (status) {
      case 'emergency':
        return AppTheme.darkTheme.colorScheme.error;
      case 'active':
        return AppTheme.darkTheme.colorScheme.tertiary;
      case 'reported':
        return AppTheme.darkTheme.colorScheme.secondary;
      case 'resolved':
        return AppTheme.successGreen;
      default:
        return AppTheme.darkTheme.colorScheme.onSurfaceVariant;
    }
  }

  String _getStatusIcon(String status) {
    switch (status) {
      case 'emergency':
        return 'emergency';
      case 'active':
        return 'warning';
      case 'reported':
        return 'report';
      case 'resolved':
        return 'check_circle';
      default:
        return 'info';
    }
  }
}
