import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class IncidentTypeSelectorWidget extends StatelessWidget {
  final List<Map<String, dynamic>> incidentTypes;
  final String selectedType;
  final Function(String) onTypeSelected;

  const IncidentTypeSelectorWidget({
    super.key,
    required this.incidentTypes,
    required this.selectedType,
    required this.onTypeSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Incident Type *',
          style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
            color: AppTheme.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 2.h),
        SizedBox(
          height: 6.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: incidentTypes.length,
            separatorBuilder: (context, index) => SizedBox(width: 3.w),
            itemBuilder: (context, index) {
              final incident = incidentTypes[index];
              final isSelected = selectedType == incident['type'];

              return GestureDetector(
                onTap: () => onTypeSelected(incident['type'] as String),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? (incident['color'] as Color).withValues(alpha: 0.2)
                        : AppTheme.darkTheme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected
                          ? incident['color'] as Color
                          : AppTheme.borderSubtle,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomIconWidget(
                        iconName: incident['icon'] as String,
                        color: isSelected
                            ? incident['color'] as Color
                            : AppTheme.textSecondary,
                        size: 18,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        incident['type'] as String,
                        style:
                            AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                          color: isSelected
                              ? incident['color'] as Color
                              : AppTheme.textSecondary,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
