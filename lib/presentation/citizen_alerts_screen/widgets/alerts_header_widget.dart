import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class AlertsHeaderWidget extends StatelessWidget {
  final int unreadCount;
  final VoidCallback onMarkAllRead;
  final bool showOnlyUnread;
  final VoidCallback onToggleUnread;

  const AlertsHeaderWidget({
    super.key,
    required this.unreadCount,
    required this.onMarkAllRead,
    required this.showOnlyUnread,
    required this.onToggleUnread,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: AppTheme.darkTheme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: AppTheme.darkTheme.dividerColor,
            width: 0.5,
          ),
        ),
      ),
      child: Column(
        children: [
          // Top row
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Alerts',
                      style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 0.5.h),
                    Row(
                      children: [
                        if (unreadCount > 0) ...[
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 2.w, vertical: 0.5.h),
                            decoration: BoxDecoration(
                              color: AppTheme.darkTheme.colorScheme.primary,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '$unreadCount new',
                              style: AppTheme.darkTheme.textTheme.labelSmall
                                  ?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(width: 2.w),
                        ],
                        Text(
                          'Stay informed about your area',
                          style:
                              AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                            color:
                                AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                icon: CustomIconWidget(
                  iconName: 'more_vert',
                  size: 24,
                  color: AppTheme.darkTheme.colorScheme.onSurface,
                ),
                onSelected: (value) {
                  switch (value) {
                    case 'mark_all_read':
                      onMarkAllRead();
                      break;
                    case 'settings':
                      // Handle settings
                      break;
                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: 'mark_all_read',
                    child: Row(
                      children: [
                        CustomIconWidget(
                          iconName: 'mark_email_read',
                          size: 20,
                          color: AppTheme.darkTheme.colorScheme.onSurface,
                        ),
                        SizedBox(width: 3.w),
                        Text('Mark all as read'),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'settings',
                    child: Row(
                      children: [
                        CustomIconWidget(
                          iconName: 'settings',
                          size: 20,
                          color: AppTheme.darkTheme.colorScheme.onSurface,
                        ),
                        SizedBox(width: 3.w),
                        Text('Notification settings'),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: 2.h),

          // Filter toggle
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: onToggleUnread,
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
                    decoration: BoxDecoration(
                      color: showOnlyUnread
                          ? AppTheme.darkTheme.colorScheme.primary
                              .withValues(alpha: 0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: showOnlyUnread
                            ? AppTheme.darkTheme.colorScheme.primary
                            : AppTheme.darkTheme.dividerColor,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CustomIconWidget(
                          iconName:
                              showOnlyUnread ? 'visibility_off' : 'visibility',
                          size: 20,
                          color: showOnlyUnread
                              ? AppTheme.darkTheme.colorScheme.primary
                              : AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                        ),
                        SizedBox(width: 2.w),
                        Text(
                          showOnlyUnread
                              ? 'Showing unread only'
                              : 'Show unread only',
                          style:
                              AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                            color: showOnlyUnread
                                ? AppTheme.darkTheme.colorScheme.primary
                                : AppTheme.darkTheme.colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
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
