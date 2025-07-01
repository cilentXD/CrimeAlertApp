import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class MedicalInfoCardWidget extends StatefulWidget {
  final Map<String, dynamic> medicalInfo;

  const MedicalInfoCardWidget({
    super.key,
    required this.medicalInfo,
  });

  @override
  State<MedicalInfoCardWidget> createState() => _MedicalInfoCardWidgetState();
}

class _MedicalInfoCardWidgetState extends State<MedicalInfoCardWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.secondaryDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.borderSubtle),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            child: Container(
              padding: EdgeInsets.all(4.w),
              child: Row(
                children: [
                  Container(
                    width: 10.w,
                    height: 10.w,
                    decoration: BoxDecoration(
                      color: AppTheme.accentRed.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: CustomIconWidget(
                      iconName: 'medical_information',
                      color: AppTheme.accentRed,
                      size: 20,
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Medical Information",
                          style: AppTheme.darkTheme.textTheme.titleMedium
                              ?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 0.5.h),
                        Text(
                          "Critical health details for first responders",
                          style:
                              AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  CustomIconWidget(
                    iconName: _isExpanded ? 'expand_less' : 'expand_more',
                    color: AppTheme.textSecondary,
                    size: 24,
                  ),
                ],
              ),
            ),
          ),
          if (_isExpanded) ...[
            Divider(color: AppTheme.borderSubtle, height: 1),
            Padding(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildMedicalInfoRow(
                    "Blood Type",
                    widget.medicalInfo["bloodType"] as String,
                    Icons.bloodtype,
                    AppTheme.accentRed,
                  ),
                  SizedBox(height: 2.h),
                  _buildMedicalInfoSection(
                    "Allergies",
                    (widget.medicalInfo["allergies"] as List).cast<String>(),
                    Icons.warning,
                    AppTheme.warningAmber,
                  ),
                  SizedBox(height: 2.h),
                  _buildMedicalInfoSection(
                    "Current Medications",
                    (widget.medicalInfo["medications"] as List).cast<String>(),
                    Icons.medication,
                    AppTheme.infoBlue,
                  ),
                  SizedBox(height: 2.h),
                  _buildMedicalInfoSection(
                    "Medical Conditions",
                    (widget.medicalInfo["conditions"] as List).cast<String>(),
                    Icons.health_and_safety,
                    AppTheme.successGreen,
                  ),
                  SizedBox(height: 2.h),
                  _buildEmergencyNotes(),
                  SizedBox(height: 2.h),
                  _buildLastUpdated(),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMedicalInfoRow(
      String label, String value, IconData icon, Color color) {
    return Row(
      children: [
        Container(
          width: 8.w,
          height: 8.w,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: color,
            size: 16,
          ),
        ),
        SizedBox(width: 3.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTheme.darkTheme.textTheme.labelMedium?.copyWith(
                  color: AppTheme.textSecondary,
                ),
              ),
              SizedBox(height: 0.5.h),
              Text(
                value,
                style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMedicalInfoSection(
      String label, List<String> items, IconData icon, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 8.w,
              height: 8.w,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: color,
                size: 16,
              ),
            ),
            SizedBox(width: 3.w),
            Text(
              label,
              style: AppTheme.darkTheme.textTheme.labelMedium?.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
          ],
        ),
        SizedBox(height: 1.h),
        Padding(
          padding: EdgeInsets.only(left: 11.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: items
                .map((item) => Padding(
                      padding: EdgeInsets.only(bottom: 0.5.h),
                      child: Row(
                        children: [
                          Container(
                            width: 1.w,
                            height: 1.w,
                            decoration: BoxDecoration(
                              color: AppTheme.textSecondary,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 2.w),
                          Expanded(
                            child: Text(
                              item,
                              style: AppTheme.darkTheme.textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildEmergencyNotes() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: AppTheme.warningAmber.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.warningAmber.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: 'priority_high',
                color: AppTheme.warningAmber,
                size: 16,
              ),
              SizedBox(width: 2.w),
              Text(
                "Emergency Notes",
                style: AppTheme.darkTheme.textTheme.labelMedium?.copyWith(
                  color: AppTheme.warningAmber,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 1.h),
          Text(
            widget.medicalInfo["emergencyNotes"] as String,
            style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLastUpdated() {
    return Row(
      children: [
        CustomIconWidget(
          iconName: 'update',
          color: AppTheme.textSecondary,
          size: 16,
        ),
        SizedBox(width: 2.w),
        Text(
          "Last updated: ${widget.medicalInfo["lastUpdated"]}",
          style: AppTheme.darkTheme.textTheme.labelSmall?.copyWith(
            color: AppTheme.textSecondary,
          ),
        ),
        Spacer(),
        TextButton(
          onPressed: () {
            // Navigate to medical info edit screen
            print("Edit medical information");
          },
          child: Text(
            "Edit",
            style: AppTheme.darkTheme.textTheme.labelMedium?.copyWith(
              color: AppTheme.infoBlue,
            ),
          ),
        ),
      ],
    );
  }
}
