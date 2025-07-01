import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class SafetyToolsWidget extends StatelessWidget {
  const SafetyToolsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> tools = [
      {
        "title": "Panic Button",
        "description": "Send immediate alert to emergency contacts",
        "icon": "emergency",
        "color": Colors.red,
        "isEnabled": true,
      },
      {
        "title": "Share Location",
        "description": "Share your real-time location with trusted contacts",
        "icon": "share_location",
        "color": Colors.blue,
        "isEnabled": true,
      },
      {
        "title": "Safe Route",
        "description": "Find the safest route to your destination",
        "icon": "route",
        "color": Colors.green,
        "isEnabled": true,
      },
      {
        "title": "Check-in Timer",
        "description": "Set automatic safety check-ins",
        "icon": "schedule",
        "color": Colors.orange,
        "isEnabled": true,
      },
      {
        "title": "Flashlight",
        "description": "Quick access to your phone's flashlight",
        "icon": "flashlight_on",
        "color": Colors.yellow.shade600,
        "isEnabled": true,
      },
      {
        "title": "Sound Alarm",
        "description": "Activate loud alarm to attract attention",
        "icon": "volume_up",
        "color": Colors.purple,
        "isEnabled": true,
      },
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color:
                  AppTheme.darkTheme.colorScheme.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.darkTheme.colorScheme.primary,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                CustomIconWidget(
                  iconName: 'build',
                  size: 32,
                  color: AppTheme.darkTheme.colorScheme.primary,
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Safety Tools',
                        style:
                            AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
                          color: AppTheme.darkTheme.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Emergency tools at your fingertips',
                        style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                          color: AppTheme.darkTheme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 3.h),

          // Tools grid
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 4.w,
              mainAxisSpacing: 2.h,
              childAspectRatio: 1.1,
            ),
            itemCount: tools.length,
            itemBuilder: (context, index) {
              final tool = tools[index];
              return _buildToolCard(context, tool);
            },
          ),

          SizedBox(height: 3.h),

          // Settings section
          Text(
            'Safety Settings',
            style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 2.h),

          _buildSettingItem(
            'Auto-location sharing',
            'Automatically share location during emergencies',
            true,
            (value) {
              // Handle setting change
            },
          ),
          _buildSettingItem(
            'Emergency contact alerts',
            'Send automatic alerts to emergency contacts',
            true,
            (value) {
              // Handle setting change
            },
          ),
          _buildSettingItem(
            'Silent mode override',
            'Allow emergency sounds even in silent mode',
            false,
            (value) {
              // Handle setting change
            },
          ),
        ],
      ),
    );
  }

  Widget _buildToolCard(BuildContext context, Map<String, dynamic> tool) {
    return GestureDetector(
      onTap: tool['isEnabled']
          ? () {
              _handleToolAction(context, tool);
            }
          : null,
      child: Container(
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: tool['isEnabled']
              ? AppTheme.darkTheme.colorScheme.surface
              : AppTheme.darkTheme.colorScheme.surface.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: tool['isEnabled']
                ? tool['color'].withValues(alpha: 0.3)
                : AppTheme.darkTheme.dividerColor,
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: tool['isEnabled']
                    ? tool['color'].withValues(alpha: 0.1)
                    : AppTheme.darkTheme.colorScheme.onSurfaceVariant
                        .withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: CustomIconWidget(
                iconName: tool['icon'],
                size: 32,
                color: tool['isEnabled']
                    ? tool['color']
                    : AppTheme.darkTheme.colorScheme.onSurfaceVariant,
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              tool['title'],
              style: AppTheme.darkTheme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: tool['isEnabled']
                    ? AppTheme.darkTheme.colorScheme.onSurface
                    : AppTheme.darkTheme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 0.5.h),
            Flexible(
              child: Text(
                tool['description'],
                style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                  color: tool['isEnabled']
                      ? AppTheme.darkTheme.colorScheme.onSurfaceVariant
                      : AppTheme.darkTheme.colorScheme.onSurfaceVariant
                          .withValues(alpha: 0.5),
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (!tool['isEnabled'])
              Container(
                margin: EdgeInsets.only(top: 1.h),
                padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                decoration: BoxDecoration(
                  color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Coming Soon',
                  style: AppTheme.darkTheme.textTheme.labelSmall?.copyWith(
                    color: AppTheme.darkTheme.colorScheme.surface,
                    fontSize: 10,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem(
    String title,
    String description,
    bool value,
    Function(bool) onChanged,
  ) {
    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.darkTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.darkTheme.dividerColor,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTheme.darkTheme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 0.3.h),
                Text(
                  description,
                  style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  void _handleToolAction(BuildContext context, Map<String, dynamic> tool) {
    String message = '';
    switch (tool['title']) {
      case 'Panic Button':
        message = 'Emergency alert sent to your contacts!';
        break;
      case 'Share Location':
        message = 'Location shared with trusted contacts';
        break;
      case 'Flashlight':
        message = 'Flashlight activated';
        break;
      case 'Sound Alarm':
        message = 'Sound alarm activated';
        break;
      default:
        message = '${tool['title']} activated';
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: tool['color'],
      ),
    );
  }
}
