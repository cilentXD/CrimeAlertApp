import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class CustomInfoWindow extends StatelessWidget {
  final String title;
  final String time;

  const CustomInfoWindow({
    super.key,
    required this.title,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.w),
        decoration: BoxDecoration(
          color: AppTheme.surfaceDark.withOpacity(0.9),
          borderRadius: BorderRadius.circular(2.w),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: TextStyle(
                color: AppTheme.textPrimaryDark,
                fontWeight: FontWeight.bold,
                fontSize: 11.sp,
              ),
            ),
            SizedBox(width: 2.w),
            Text(
              '•',
              style: TextStyle(
                color: AppTheme.textSecondaryDark,
                fontSize: 11.sp,
              ),
            ),
            SizedBox(width: 2.w),
            Text(
              time,
              style: TextStyle(
                color: AppTheme.textSecondaryDark,
                fontSize: 10.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
