
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class IncidentBottomSheetWidget extends StatelessWidget {
  final Map<String, dynamic> incident;
  final VoidCallback onClose;

  const IncidentBottomSheetWidget({
    super.key,
    required this.incident,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.4,
      maxChildSize: 0.8,
      minChildSize: 0.3,
      builder: (context, scrollController) => Container(
        decoration: BoxDecoration(
          color: AppTheme.surfaceDark,
          borderRadius: BorderRadius.vertical(top: Radius.circular(5.w)),
          boxShadow: [
            BoxShadow(
              color: AppTheme.shadowDark,
              blurRadius: 12,
              offset: Offset(0, -4),
            ),
          ],
        ),
        child: Column(
          children: [
            // Handle and header
            Container(
              padding: EdgeInsets.all(4.w),
              child: Column(
                children: [
                  Container(
                    width: 10.w,
                    height: 1.w,
                    decoration: BoxDecoration(
                      color: AppTheme.borderDark,
                      borderRadius: BorderRadius.circular(2.w),
                    ),
                  ),
                  SizedBox(height: 3.w),
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(2.w),
                        decoration: BoxDecoration(
                          color: _getIncidentTypeColor(incident['type'])
                              .withAlpha(51),
                          borderRadius: BorderRadius.circular(2.w),
                        ),
                        child: Icon(
                          _getIncidentTypeIcon(incident['type']),
                          color: _getIncidentTypeColor(incident['type']),
                          size: 6.w,
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              incident['title'],
                              style: TextStyle(
                                color: AppTheme.textPrimaryDark,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 1.w),
                            Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 2.w, vertical: 0.5.w),
                                  decoration: BoxDecoration(
                                    color:
                                        _getSeverityColor(incident['severity'])
                                            .withAlpha(51),
                                    borderRadius: BorderRadius.circular(1.w),
                                  ),
                                  child: Text(
                                    incident['severity'].toUpperCase(),
                                    style: TextStyle(
                                      color: _getSeverityColor(
                                          incident['severity']),
                                      fontSize: 10.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 2.w),
                                Text(
                                  incident['timestamp'],
                                  style: TextStyle(
                                    color: AppTheme.textSecondaryDark,
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: onClose,
                        icon: Icon(
                          Icons.close,
                          color: AppTheme.textSecondaryDark,
                          size: 6.w,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                controller: scrollController,
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Description
                    Text(
                      'Description',
                      style: TextStyle(
                        color: AppTheme.textPrimaryDark,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 2.w),
                    Text(
                      incident['description'],
                      style: TextStyle(
                        color: AppTheme.textSecondaryDark,
                        fontSize: 13.sp,
                        height: 1.4,
                      ),
                    ),

                    SizedBox(height: 4.w),

                    // Location and time
                    Container(
                      padding: EdgeInsets.all(3.w),
                      decoration: BoxDecoration(
                        color: AppTheme.backgroundDark,
                        borderRadius: BorderRadius.circular(2.w),
                        border: Border.all(
                          color: AppTheme.borderDark,
                          width: 0.5,
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.location_on,
                                color: AppTheme.textSecondaryDark,
                                size: 4.w,
                              ),
                              SizedBox(width: 2.w),
                              Text(
                                'Approximate location',
                                style: TextStyle(
                                  color: AppTheme.textSecondaryDark,
                                  fontSize: 12.sp,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 2.w),
                          Row(
                            children: [
                              Icon(
                                Icons.access_time,
                                color: AppTheme.textSecondaryDark,
                                size: 4.w,
                              ),
                              SizedBox(width: 2.w),
                              Text(
                                'Reported ${incident['timestamp']}',
                                style: TextStyle(
                                  color: AppTheme.textSecondaryDark,
                                  fontSize: 12.sp,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 4.w),

                    // Action buttons
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => _shareIncident(context),
                            icon: Icon(
                              Icons.share,
                              size: 4.w,
                              color: AppTheme.textPrimaryDark,
                            ),
                            label: Text(
                              'Share',
                              style: TextStyle(
                                color: AppTheme.textPrimaryDark,
                                fontSize: 13.sp,
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(color: AppTheme.borderDark),
                              padding: EdgeInsets.symmetric(vertical: 3.w),
                            ),
                          ),
                        ),
                        SizedBox(width: 3.w),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => _reportUpdate(context),
                            icon: Icon(
                              Icons.add_comment,
                              size: 4.w,
                              color: AppTheme.textPrimaryDark,
                            ),
                            label: Text(
                              'Update',
                              style: TextStyle(
                                color: AppTheme.textPrimaryDark,
                                fontSize: 13.sp,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.successDark,
                              padding: EdgeInsets.symmetric(vertical: 3.w),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 4.w),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getSeverityColor(String severity) {
    switch (severity) {
      case 'urgent':
        return AppTheme.accentDark;
      case 'high':
        return const Color(0xFFFF6B6B);
      case 'medium':
        return AppTheme.warningDark;
      case 'low':
        return AppTheme.successDark;
      default:
        return AppTheme.textSecondaryDark;
    }
  }

  IconData _getIncidentTypeIcon(String type) {
    switch (type) {
      case 'violence':
        return Icons.warning;
      case 'theft':
        return Icons.money_off;
      case 'traffic':
        return Icons.traffic;
      case 'other':
        return Icons.report;
      default:
        return Icons.location_on;
    }
  }

  Color _getIncidentTypeColor(String type) {
    switch (type) {
      case 'violence':
        return AppTheme.accentDark;
      case 'theft':
        return const Color(0xFFFF9800);
      case 'traffic':
        return const Color(0xFF2196F3);
      case 'other':
        return const Color(0xFF607D8B);
      default:
        return AppTheme.textSecondaryDark;
    }
  }

  void _shareIncident(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Incident shared'),
        backgroundColor: AppTheme.surfaceDark,
      ),
    );
  }

  void _reportUpdate(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Update reported'),
        backgroundColor: AppTheme.surfaceDark,
      ),
    );
  }
}
