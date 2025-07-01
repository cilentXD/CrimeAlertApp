
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class MapHeaderWidget extends StatelessWidget {
  final VoidCallback onSearchTap;
  final VoidCallback onProfileTap;

  const MapHeaderWidget({
    super.key,
    required this.onSearchTap,
    required this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 3.w),
      decoration: BoxDecoration(
        color: AppTheme.surfaceDark.withAlpha(242),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(5.w)),
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowDark,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Search bar
          Expanded(
            child: GestureDetector(
              onTap: onSearchTap,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 3.w),
                decoration: BoxDecoration(
                  color: AppTheme.backgroundDark,
                  borderRadius: BorderRadius.circular(8.w),
                  border: Border.all(
                    color: AppTheme.borderDark,
                    width: 0.5,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.search,
                      color: AppTheme.textSecondaryDark,
                      size: 5.w,
                    ),
                    SizedBox(width: 3.w),
                    Text(
                      'Search location...',
                      style: TextStyle(
                        color: AppTheme.textSecondaryDark,
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SizedBox(width: 3.w),

          // Profile button
          GestureDetector(
            onTap: onProfileTap,
            child: Container(
              padding: EdgeInsets.all(2.5.w),
              decoration: BoxDecoration(
                color: AppTheme.surfaceLight,
                borderRadius: BorderRadius.circular(2.5.w),
              ),
              child: Icon(
                Icons.person_outline,
                size: 6.w,
                color: AppTheme.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
