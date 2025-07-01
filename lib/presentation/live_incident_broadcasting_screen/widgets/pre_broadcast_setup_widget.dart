import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class PreBroadcastSetupWidget extends StatelessWidget {
  final String selectedIncidentType;
  final String privacySetting;
  final List<String> incidentTypes;
  final List<String> privacySettings;
  final Function(String) onIncidentTypeChanged;
  final Function(String) onPrivacySettingChanged;
  final VoidCallback onStartBroadcast;
  final VoidCallback onCancel;

  const PreBroadcastSetupWidget({
    super.key,
    required this.selectedIncidentType,
    required this.privacySetting,
    required this.incidentTypes,
    required this.privacySettings,
    required this.onIncidentTypeChanged,
    required this.onPrivacySettingChanged,
    required this.onStartBroadcast,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppTheme.primaryDark.withValues(alpha: 0.95),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  GestureDetector(
                    onTap: onCancel,
                    child: Container(
                      padding: EdgeInsets.all(2.w),
                      decoration: BoxDecoration(
                        color: AppTheme.secondaryDark,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: CustomIconWidget(
                        iconName: 'close',
                        size: 20.sp,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    'Go Live Setup',
                    style: AppTheme.darkTheme.textTheme.headlineSmall?.copyWith(
                      color: AppTheme.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 4.h),

              // Incident Type Selection
              Text(
                'Incident Type',
                style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),

              SizedBox(height: 2.h),

              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                decoration: BoxDecoration(
                  color: AppTheme.secondaryDark,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppTheme.borderSubtle,
                    width: 1,
                  ),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedIncidentType,
                    isExpanded: true,
                    dropdownColor: AppTheme.secondaryDark,
                    style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textPrimary,
                    ),
                    icon: CustomIconWidget(
                      iconName: 'keyboard_arrow_down',
                      size: 20.sp,
                      color: AppTheme.textSecondary,
                    ),
                    items: incidentTypes.map((String type) {
                      return DropdownMenuItem<String>(
                        value: type,
                        child: Row(
                          children: [
                            CustomIconWidget(
                              iconName: _getIncidentIcon(type),
                              size: 18.sp,
                              color: _getIncidentColor(type),
                            ),
                            SizedBox(width: 3.w),
                            Text(
                              type,
                              style: AppTheme.darkTheme.textTheme.bodyMedium
                                  ?.copyWith(
                                color: AppTheme.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        onIncidentTypeChanged(newValue);
                      }
                    },
                  ),
                ),
              ),

              SizedBox(height: 4.h),

              // Privacy Settings
              Text(
                'Privacy Setting',
                style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),

              SizedBox(height: 2.h),

              Column(
                children: privacySettings.map((setting) {
                  return GestureDetector(
                    onTap: () => onPrivacySettingChanged(setting),
                    child: Container(
                      width: double.infinity,
                      margin: EdgeInsets.only(bottom: 2.h),
                      padding:
                          EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                      decoration: BoxDecoration(
                        color: privacySetting == setting
                            ? AppTheme.infoBlue.withValues(alpha: 0.1)
                            : AppTheme.secondaryDark,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: privacySetting == setting
                              ? AppTheme.infoBlue
                              : AppTheme.borderSubtle,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          CustomIconWidget(
                            iconName: _getPrivacyIcon(setting),
                            size: 20.sp,
                            color: privacySetting == setting
                                ? AppTheme.infoBlue
                                : AppTheme.textSecondary,
                          ),
                          SizedBox(width: 3.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  setting,
                                  style: AppTheme.darkTheme.textTheme.bodyMedium
                                      ?.copyWith(
                                    color: AppTheme.textPrimary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(height: 0.5.h),
                                Text(
                                  _getPrivacyDescription(setting),
                                  style: AppTheme.darkTheme.textTheme.bodySmall
                                      ?.copyWith(
                                    color: AppTheme.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (privacySetting == setting)
                            CustomIconWidget(
                              iconName: 'check_circle',
                              size: 20.sp,
                              color: AppTheme.infoBlue,
                            ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),

              Spacer(),

              // Emergency Contact Notification
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: AppTheme.warningAmber.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppTheme.warningAmber.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'info',
                      size: 20.sp,
                      color: AppTheme.warningAmber,
                    ),
                    SizedBox(width: 3.w),
                    Expanded(
                      child: Text(
                        'Emergency contacts will be automatically notified when you go live',
                        style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                          color: AppTheme.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 3.h),

              // Start Broadcast Button
              SizedBox(
                width: double.infinity,
                height: 6.h,
                child: ElevatedButton(
                  onPressed: onStartBroadcast,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.accentRed,
                    foregroundColor: AppTheme.textPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomIconWidget(
                        iconName: 'videocam',
                        size: 20.sp,
                        color: AppTheme.textPrimary,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        'Start Live Broadcast',
                        style:
                            AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                          color: AppTheme.textPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getIncidentIcon(String type) {
    switch (type) {
      case 'Medical Emergency':
        return 'local_hospital';
      case 'Fire Emergency':
        return 'local_fire_department';
      case 'Crime in Progress':
        return 'security';
      case 'Natural Disaster':
        return 'warning';
      case 'Traffic Accident':
        return 'car_crash';
      case 'Missing Person':
        return 'person_search';
      case 'Suspicious Activity':
        return 'visibility';
      default:
        return 'emergency';
    }
  }

  Color _getIncidentColor(String type) {
    switch (type) {
      case 'Medical Emergency':
      case 'Fire Emergency':
      case 'Crime in Progress':
        return AppTheme.accentRed;
      case 'Natural Disaster':
      case 'Traffic Accident':
        return AppTheme.warningAmber;
      case 'Missing Person':
      case 'Suspicious Activity':
        return AppTheme.infoBlue;
      default:
        return AppTheme.textSecondary;
    }
  }

  String _getPrivacyIcon(String setting) {
    switch (setting) {
      case 'Public':
        return 'public';
      case 'Followers Only':
        return 'group';
      case 'Emergency Contacts Only':
        return 'contact_emergency';
      default:
        return 'lock';
    }
  }

  String _getPrivacyDescription(String setting) {
    switch (setting) {
      case 'Public':
        return 'Anyone can view your broadcast';
      case 'Followers Only':
        return 'Only your followers can view';
      case 'Emergency Contacts Only':
        return 'Only emergency contacts can view';
      default:
        return '';
    }
  }
}
