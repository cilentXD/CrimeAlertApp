
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'dart:ui';

import '../../../core/app_export.dart';

class FilterButtonsWidget extends StatelessWidget {
  final Set<String> activeFilters;
  final Function(String) onFilterToggle;

  const FilterButtonsWidget({
    super.key,
    required this.activeFilters,
    required this.onFilterToggle,
  });

  @override
  Widget build(BuildContext context) {
    final filters = [
      {
        'key': 'violence',
        'label': 'Violence',
        'icon': Icons.warning,
        'color': AppTheme.accentDark
      },
      {
        'key': 'theft',
        'label': 'Theft',
        'icon': Icons.money_off,
        'color': Color(0xFFFF9800)
      },
      {
        'key': 'traffic',
        'label': 'Traffic',
        'icon': Icons.traffic,
        'color': Color(0xFF2196F3)
      },
      {
        'key': 'other',
        'label': 'Other',
        'icon': Icons.report,
        'color': Color(0xFF607D8B)
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: filters.map((filter) {
        final isActive = activeFilters.contains(filter['key']);
        final color = filter['color'] as Color;

        return Container(
          margin: EdgeInsets.only(bottom: 2.w),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
              child: GestureDetector(
                onTap: () => onFilterToggle(filter['key'] as String),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.w),
                  decoration: BoxDecoration(
                    color: isActive
                        ? color.withOpacity(0.3)
                        : Colors.black.withOpacity(0.2),
                    border: Border.all(
                      color: isActive
                          ? color.withOpacity(0.8)
                          : Colors.white.withOpacity(0.2),
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        filter['icon'] as IconData,
                        color: isActive ? color : Colors.white.withOpacity(0.8),
                        size: 4.w,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        filter['label'] as String,
                        style: TextStyle(
                          color: isActive
                              ? Colors.white
                              : Colors.white.withOpacity(0.8),
                          fontSize: 11.sp,
                          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
