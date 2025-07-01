import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class IncidentTypeButtonsWidget extends StatelessWidget {
  final Function(String) onIncidentSelected;

  const IncidentTypeButtonsWidget({
    super.key,
    required this.onIncidentSelected,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> incidentTypes = [
      {
        "type": "Medical",
        "icon": "medical_services",
        "color": AppTheme.accentRed,
        "description": "Medical Emergency",
      },
      {
        "type": "Fire",
        "icon": "local_fire_department",
        "color": AppTheme.warningAmber,
        "description": "Fire Emergency",
      },
      {
        "type": "Police",
        "icon": "local_police",
        "color": AppTheme.infoBlue,
        "description": "Police Emergency",
      },
      {
        "type": "Personal Safety",
        "icon": "security",
        "color": AppTheme.successGreen,
        "description": "Personal Safety",
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Quick Emergency Types",
          style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 2.h),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 3.w,
            mainAxisSpacing: 2.h,
            childAspectRatio: 1.2,
          ),
          itemCount: incidentTypes.length,
          itemBuilder: (context, index) {
            final incident = incidentTypes[index];
            return _buildIncidentButton(incident);
          },
        ),
      ],
    );
  }

  Widget _buildIncidentButton(Map<String, dynamic> incident) {
    return GestureDetector(
      onTap: () => onIncidentSelected(incident["type"] as String),
      child: Container(
        padding: EdgeInsets.all(3.w),
        decoration: BoxDecoration(
          color: AppTheme.secondaryDark,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.borderSubtle),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 12.w,
              height: 12.w,
              decoration: BoxDecoration(
                color: (incident["color"] as Color).withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: CustomIconWidget(
                iconName: incident["icon"] as String,
                color: incident["color"] as Color,
                size: 24,
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              incident["type"] as String,
              style: AppTheme.darkTheme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 0.5.h),
            Text(
              incident["description"] as String,
              style: AppTheme.darkTheme.textTheme.labelSmall?.copyWith(
                color: AppTheme.textSecondary,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
