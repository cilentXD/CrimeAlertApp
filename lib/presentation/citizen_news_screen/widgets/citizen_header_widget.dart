import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class CitizenHeaderWidget extends StatelessWidget {
  const CitizenHeaderWidget({super.key});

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
      child: Row(
        children: [
          // Nationwide Logo/Title
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 8.w,
                  height: 8.w,
                  decoration: BoxDecoration(
                    color: AppTheme.darkTheme.colorScheme.primary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Center(
                    child: Text(
                      'N',
                      style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                        color: AppTheme.darkTheme.colorScheme.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 3.w),
                Text(
                  'Nationwide',
                  style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // Action buttons
          Row(
            children: [
              IconButton(
                onPressed: () {
                  // Handle search
                },
                icon: CustomIconWidget(
                  iconName: 'search',
                  size: 24,
                  color: AppTheme.darkTheme.colorScheme.onSurface,
                ),
              ),
              IconButton(
                onPressed: () {
                  // Handle notifications
                },
                icon: Stack(
                  children: [
                    CustomIconWidget(
                      iconName: 'notifications',
                      size: 24,
                      color: AppTheme.darkTheme.colorScheme.onSurface,
                    ),
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: AppTheme.darkTheme.colorScheme.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {
                  // Handle profile menu
                },
                icon: CircleAvatar(
                  radius: 12,
                  backgroundImage: NetworkImage(
                    'https://images.pexels.com/photos/3763188/pexels-photo-3763188.jpeg?auto=compress&cs=tinysrgb&w=150',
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
