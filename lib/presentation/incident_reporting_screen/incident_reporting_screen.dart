import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/datetime_picker_widget.dart';
import './widgets/emergency_priority_widget.dart';
import './widgets/incident_description_widget.dart';
import './widgets/incident_type_selector_widget.dart';
import './widgets/location_confirmation_widget.dart';
import './widgets/location_details_widget.dart';
import './widgets/media_capture_widget.dart';
import './widgets/privacy_settings_widget.dart';

class IncidentReportingScreen extends StatefulWidget {
  const IncidentReportingScreen({super.key});

  @override
  State<IncidentReportingScreen> createState() =>
      _IncidentReportingScreenState();
}

class _IncidentReportingScreenState extends State<IncidentReportingScreen> {
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _locationDetailsController =
      TextEditingController();

  String selectedIncidentType = 'Shooting';
  DateTime selectedDateTime = DateTime.now();
  bool isAnonymous = false;
  double emergencyPriority = 3.0;
  bool showLocationDetails = false;
  bool isSubmitting = false;
  List<String> capturedMedia = [];

  final List<Map<String, dynamic>> incidentTypes = [
    {'type': 'Shooting', 'icon': 'gps_fixed', 'color': AppTheme.accentRed},
    {
      'type': 'Missing Person',
      'icon': 'person_search',
      'color': AppTheme.warningAmber
    },
    {'type': 'Theft', 'icon': 'security', 'color': AppTheme.infoBlue},
    {'type': 'Assault', 'icon': 'warning', 'color': AppTheme.accentRed},
    {
      'type': 'Suspicious Activity',
      'icon': 'visibility',
      'color': AppTheme.warningAmber
    },
    {'type': 'Other', 'icon': 'more_horiz', 'color': AppTheme.textSecondary},
  ];

  final Map<String, dynamic> currentLocation = {
    'address': 'Dhanmondi 32, Dhaka 1209, Bangladesh',
    'coordinates': '23.7465° N, 90.3765° E',
    'mapThumbnail':
        'https://images.pexels.com/photos/2034892/pexels-photo-2034892.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1'
  };

  @override
  void dispose() {
    _descriptionController.dispose();
    _locationDetailsController.dispose();
    super.dispose();
  }

  bool _isFormValid() {
    return _descriptionController.text.trim().isNotEmpty &&
        selectedIncidentType.isNotEmpty;
  }

  void _submitReport() async {
    if (!_isFormValid()) return;

    setState(() {
      isSubmitting = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {
        isSubmitting = false;
      });

      _showSuccessDialog();
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkTheme.colorScheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Row(
          children: [
            CustomIconWidget(
              iconName: 'check_circle',
              color: AppTheme.successGreen,
              size: 24,
            ),
            SizedBox(width: 2.w),
            Text(
              'Report Submitted',
              style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
                color: AppTheme.textPrimary,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Incident ID: #INC${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
              style: AppTheme.dataTextStyle(isLight: false, fontSize: 14),
            ),
            SizedBox(height: 2.h),
            Text(
              'Your report has been submitted successfully. Our team will review it within 15 minutes.',
              style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.darkTheme.scaffoldBackgroundColor,
        elevation: 0,
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            'Cancel',
            style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
        ),
        leadingWidth: 20.w,
        title: Text(
          'Report Incident',
          style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
            color: AppTheme.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          Container(
            margin: EdgeInsets.only(right: 4.w),
            child: ElevatedButton(
              onPressed: _isFormValid() && !isSubmitting ? _submitReport : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: _isFormValid()
                    ? AppTheme.accentRed
                    : AppTheme.textSecondary,
                foregroundColor: AppTheme.textPrimary,
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: isSubmitting
                  ? SizedBox(
                      width: 4.w,
                      height: 4.w,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor:
                            AlwaysStoppedAnimation<Color>(AppTheme.textPrimary),
                      ),
                    )
                  : Text(
                      'Submit',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 2.h),

            // Location Confirmation
            LocationConfirmationWidget(
              locationData: currentLocation,
            ),

            SizedBox(height: 3.h),

            // Incident Type Selector
            IncidentTypeSelectorWidget(
              incidentTypes: incidentTypes,
              selectedType: selectedIncidentType,
              onTypeSelected: (type) {
                setState(() {
                  selectedIncidentType = type;
                });
              },
            ),

            SizedBox(height: 3.h),

            // Media Capture
            MediaCaptureWidget(
              capturedMedia: capturedMedia,
              onMediaCaptured: (mediaPath) {
                setState(() {
                  capturedMedia.add(mediaPath);
                });
              },
              onMediaRemoved: (index) {
                setState(() {
                  capturedMedia.removeAt(index);
                });
              },
            ),

            SizedBox(height: 3.h),

            // Incident Description
            IncidentDescriptionWidget(
              controller: _descriptionController,
              onChanged: (value) {
                setState(() {});
              },
            ),

            SizedBox(height: 3.h),

            // Date Time Picker
            DateTimePickerWidget(
              selectedDateTime: selectedDateTime,
              onDateTimeChanged: (dateTime) {
                setState(() {
                  selectedDateTime = dateTime;
                });
              },
            ),

            SizedBox(height: 3.h),

            // Privacy Settings
            PrivacySettingsWidget(
              isAnonymous: isAnonymous,
              onAnonymousChanged: (value) {
                setState(() {
                  isAnonymous = value;
                });
              },
            ),

            SizedBox(height: 3.h),

            // Emergency Priority
            EmergencyPriorityWidget(
              priority: emergencyPriority,
              onPriorityChanged: (value) {
                setState(() {
                  emergencyPriority = value;
                });
              },
            ),

            SizedBox(height: 3.h),

            // Location Details
            LocationDetailsWidget(
              controller: _locationDetailsController,
              isExpanded: showLocationDetails,
              onExpandChanged: (expanded) {
                setState(() {
                  showLocationDetails = expanded;
                });
              },
            ),

            SizedBox(height: 4.h),
          ],
        ),
      ),
    );
  }
}
