import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class LocationDisplayWidget extends StatelessWidget {
  final String currentLocation;
  final String accuracy;
  final bool isSharing;

  const LocationDisplayWidget({
    super.key,
    required this.currentLocation,
    required this.accuracy,
    required this.isSharing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.secondaryDark,
        borderRadius: BorderRadius.circular(12),
        border: isSharing
            ? Border.all(color: AppTheme.successGreen, width: 2)
            : Border.all(color: AppTheme.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: 'location_on',
                color: isSharing ? AppTheme.successGreen : AppTheme.infoBlue,
                size: 24,
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: Text(
                  "Current Location",
                  style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (isSharing)
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                  decoration: BoxDecoration(
                    color: AppTheme.successGreen,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "SHARING",
                    style: AppTheme.darkTheme.textTheme.labelSmall?.copyWith(
                      color: AppTheme.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 2.h),
          Text(
            currentLocation,
            style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textPrimary,
            ),
          ),
          SizedBox(height: 1.h),
          Row(
            children: [
              CustomIconWidget(
                iconName: 'gps_fixed',
                color: AppTheme.successGreen,
                size: 16,
              ),
              SizedBox(width: 1.w),
              Text(
                "Accuracy: $accuracy",
                style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.successGreen,
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    // Manual address override
                    _showAddressOverrideDialog(context);
                  },
                  icon: CustomIconWidget(
                    iconName: 'edit_location',
                    color: AppTheme.textPrimary,
                    size: 16,
                  ),
                  label: Text(
                    "Override Address",
                    style: AppTheme.darkTheme.textTheme.labelMedium,
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 1.5.h),
                    side: BorderSide(color: AppTheme.borderSubtle),
                  ),
                ),
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    // Refresh location
                    print("Refreshing location...");
                  },
                  icon: CustomIconWidget(
                    iconName: 'refresh',
                    color: AppTheme.textPrimary,
                    size: 16,
                  ),
                  label: Text(
                    "Refresh",
                    style: AppTheme.darkTheme.textTheme.labelMedium,
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 1.5.h),
                    side: BorderSide(color: AppTheme.borderSubtle),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showAddressOverrideDialog(BuildContext context) {
    final TextEditingController addressController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.secondaryDark,
        title: Text(
          "Override Address",
          style: AppTheme.darkTheme.textTheme.titleLarge,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Enter your exact location for emergency services:",
              style: AppTheme.darkTheme.textTheme.bodyMedium,
            ),
            SizedBox(height: 2.h),
            TextField(
              controller: addressController,
              style: AppTheme.darkTheme.textTheme.bodyMedium,
              decoration: InputDecoration(
                hintText: "Enter address...",
                prefixIcon: CustomIconWidget(
                  iconName: 'location_on',
                  color: AppTheme.textSecondary,
                  size: 20,
                ),
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              // Save override address
              Navigator.of(context).pop();
            },
            child: Text("Save"),
          ),
        ],
      ),
    );
  }
}
