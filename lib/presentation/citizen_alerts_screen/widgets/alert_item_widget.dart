import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class AlertItemWidget extends StatelessWidget {
  final Map<String, dynamic> alert;
  final Function(String) onAction;
  final VoidCallback onTap;

  const AlertItemWidget({
    super.key,
    required this.alert,
    required this.onAction,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 2.h),
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: AppTheme.darkTheme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: !alert['isRead']
                ? alert['color'].withValues(alpha: 0.3)
                : AppTheme.darkTheme.dividerColor,
            width: !alert['isRead'] ? 2.0 : 1.0,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(2.5.w),
                  decoration: BoxDecoration(
                    color: alert['color'].withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: CustomIconWidget(
                    iconName: alert['icon'],
                    size: 24,
                    color: alert['color'],
                  ),
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              alert['title'],
                              style: AppTheme.darkTheme.textTheme.titleMedium
                                  ?.copyWith(
                                fontWeight: !alert['isRead']
                                    ? FontWeight.bold
                                    : FontWeight.w600,
                              ),
                            ),
                          ),
                          if (!alert['isRead'])
                            Container(
                              width: 2.w,
                              height: 2.w,
                              decoration: BoxDecoration(
                                color: AppTheme.darkTheme.colorScheme.primary,
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                      SizedBox(height: 0.5.h),
                      Wrap(
                        spacing: 1.w,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            alert['source'],
                            style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                              color: AppTheme
                                  .darkTheme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          Text(
                            ' • ${alert['timestamp']}',
                            style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                              color: AppTheme
                                  .darkTheme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Priority indicator
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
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
              ],
            ),

            SizedBox(height: 2.h),

            // Message
            Text(
              alert['message'],
              style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                color: !alert['isRead']
                    ? AppTheme.darkTheme.colorScheme.onSurface
                    : AppTheme.darkTheme.colorScheme.onSurfaceVariant,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),

            SizedBox(height: 2.h),

            // Location
            Row(
              children: [
                CustomIconWidget(
                  iconName: 'location_on',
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
                children: [
                  ...((alert['actions'] as List).take(2).map((action) {
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(right: 2.w),
                        child: OutlinedButton(
                          onPressed: () => onAction(action),
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(
                              color: alert['color'],
                              width: 1,
                            ),
                            foregroundColor: alert['color'],
                            padding: EdgeInsets.symmetric(vertical: 1.h),
                          ),
                          child: Text(
                            action,
                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                      ),
                    );
                  }).toList()),
                  IconButton(
                    onPressed: () => _showMoreActions(context),
                    icon: CustomIconWidget(
                      iconName: 'more_horiz',
                      size: 20,
                      color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showMoreActions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.darkTheme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'More Actions',
              style: AppTheme.darkTheme.textTheme.titleMedium,
            ),
            SizedBox(height: 2.h),
            ...(alert['actions'] as List).map((action) {
              return ListTile(
                leading: CustomIconWidget(
                  iconName: _getActionIcon(action),
                  size: 24,
                  color: AppTheme.darkTheme.colorScheme.onSurface,
                ),
                title: Text(action),
                onTap: () {
                  Navigator.pop(context);
                  onAction(action);
                },
              );
            }),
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

  String _getActionIcon(String action) {
    switch (action.toLowerCase()) {
      case 'view details':
      case 'details':
        return 'info';
      case 'view map':
        return 'map';
      case 'share':
        return 'share';
      case 'dismiss':
        return 'close';
      case 'rsvp':
        return 'event';
      case 'donate':
        return 'volunteer_activism';
      case 'contact police':
        return 'local_police';
      case 'report activity':
        return 'report';
      default:
        return 'arrow_forward';
    }
  }
}
