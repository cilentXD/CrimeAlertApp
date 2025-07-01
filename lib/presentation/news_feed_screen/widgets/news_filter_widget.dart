import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class NewsFilterWidget extends StatelessWidget {
  final List<String> categories;
  final String selectedFilter;
  final Function(String) onFilterChanged;

  const NewsFilterWidget({
    super.key,
    required this.categories,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 5.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == selectedFilter;

          return Padding(
            padding: EdgeInsets.only(right: 2.w),
            child: FilterChip(
              label: Text(
                category,
                style: AppTheme.darkTheme.textTheme.labelMedium?.copyWith(
                  color: isSelected
                      ? AppTheme.darkTheme.colorScheme.onPrimary
                      : AppTheme.darkTheme.colorScheme.onSurface,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
              selected: isSelected,
              onSelected: (selected) {
                if (selected) {
                  onFilterChanged(category);
                }
              },
              backgroundColor: AppTheme.darkTheme.colorScheme.surface,
              selectedColor: _getCategoryColor(category),
              checkmarkColor: AppTheme.darkTheme.colorScheme.onPrimary,
              side: BorderSide(
                color: isSelected
                    ? _getCategoryColor(category)
                    : AppTheme.darkTheme.dividerColor,
                width: 1,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
            ),
          );
        },
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Breaking News':
        return AppTheme.darkTheme.colorScheme.error;
      case 'Safety Tips':
        return AppTheme.darkTheme.colorScheme.tertiary;
      case 'Community Updates':
        return AppTheme.darkTheme.colorScheme.secondary;
      case 'Police Reports':
        return AppTheme.darkTheme.colorScheme.primary;
      case 'All':
        return AppTheme.darkTheme.colorScheme.primary;
      default:
        return AppTheme.darkTheme.colorScheme.onSurfaceVariant;
    }
  }
}
