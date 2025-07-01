import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class AlertFilterWidget extends StatelessWidget {
  final List<String> options;
  final String selectedFilter;
  final Function(String) onFilterChanged;

  const AlertFilterWidget({
    super.key,
    required this.options,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 8.h,
      padding: EdgeInsets.symmetric(vertical: 1.h),
      decoration: BoxDecoration(
        color: AppTheme.darkTheme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: AppTheme.darkTheme.dividerColor,
            width: 0.5,
          ),
        ),
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        itemCount: options.length,
        itemBuilder: (context, index) {
          final option = options[index];
          final isSelected = selectedFilter == option;

          return GestureDetector(
            onTap: () => onFilterChanged(option),
            child: Container(
              margin: EdgeInsets.only(right: 3.w),
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppTheme.darkTheme.colorScheme.primary
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected
                      ? AppTheme.darkTheme.colorScheme.primary
                      : AppTheme.darkTheme.dividerColor,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomIconWidget(
                    iconName: _getFilterIcon(option),
                    size: 16,
                    color: isSelected
                        ? Colors.white
                        : AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    option,
                    style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                      color: isSelected
                          ? Colors.white
                          : AppTheme.darkTheme.colorScheme.onSurface,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  String _getFilterIcon(String filter) {
    switch (filter.toLowerCase()) {
      case 'all':
        return 'list';
      case 'emergency':
        return 'emergency';
      case 'traffic':
        return 'traffic';
      case 'weather':
        return 'cloud';
      case 'community':
        return 'groups';
      case 'safety':
        return 'security';
      default:
        return 'circle';
    }
  }
}
