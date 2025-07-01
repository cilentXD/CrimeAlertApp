import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class CreateAlertWidget extends StatefulWidget {
  final VoidCallback onClose;
  final Function(Map<String, dynamic>) onSubmit;

  const CreateAlertWidget({
    super.key,
    required this.onClose,
    required this.onSubmit,
  });

  @override
  State<CreateAlertWidget> createState() => _CreateAlertWidgetState();
}

class _CreateAlertWidgetState extends State<CreateAlertWidget> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();

  String _selectedType = 'suspicious_activity';
  String _selectedPriority = 'medium';

  final List<Map<String, dynamic>> _alertTypes = [
    {
      'value': 'suspicious_activity',
      'label': 'Suspicious Activity',
      'icon': 'visibility'
    },
    {'value': 'safety_concern', 'label': 'Safety Concern', 'icon': 'security'},
    {'value': 'emergency', 'label': 'Emergency', 'icon': 'emergency'},
    {'value': 'traffic', 'label': 'Traffic Issue', 'icon': 'traffic'},
    {
      'value': 'infrastructure',
      'label': 'Infrastructure',
      'icon': 'construction'
    },
  ];

  final List<Map<String, dynamic>> _priorities = [
    {'value': 'low', 'label': 'Low', 'color': Colors.green},
    {'value': 'medium', 'label': 'Medium', 'color': Colors.orange},
    {'value': 'high', 'label': 'High', 'color': Colors.red},
    {'value': 'critical', 'label': 'Critical', 'color': Colors.red.shade700},
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  void _submitAlert() {
    if (_titleController.text.isEmpty ||
        _descriptionController.text.isEmpty ||
        _locationController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please fill in all required fields'),
          backgroundColor: AppTheme.darkTheme.colorScheme.error,
        ),
      );
      return;
    }

    final alertData = {
      'type': _selectedType,
      'title': _titleController.text,
      'description': _descriptionController.text,
      'location': _locationController.text,
      'priority': _selectedPriority,
    };

    widget.onSubmit(alertData);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      color: Colors.black.withValues(alpha: 0.7),
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: AppTheme.darkTheme.colorScheme.surface,
                border: Border(
                  bottom: BorderSide(
                    color: AppTheme.darkTheme.dividerColor,
                    width: 0.5,
                  ),
                ),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: widget.onClose,
                    icon: CustomIconWidget(
                      iconName: 'close',
                      size: 24,
                      color: AppTheme.darkTheme.colorScheme.onSurface,
                    ),
                  ),
                  SizedBox(width: 2.w),
                  Expanded(
                    child: Text(
                      'Create Community Alert',
                      style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: _submitAlert,
                    child: Text('Submit'),
                  ),
                ],
              ),
            ),

            // Form
            Expanded(
              child: Container(
                color: AppTheme.darkTheme.scaffoldBackgroundColor,
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(4.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Alert Type Selection
                      Text(
                        'Alert Type',
                        style: AppTheme.darkTheme.textTheme.titleMedium,
                      ),
                      SizedBox(height: 2.h),
                      Wrap(
                        spacing: 2.w,
                        runSpacing: 1.h,
                        children: _alertTypes.map((type) {
                          final isSelected = _selectedType == type['value'];
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedType = type['value'];
                              });
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 4.w, vertical: 1.5.h),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppTheme.darkTheme.colorScheme.primary
                                        .withValues(alpha: 0.2)
                                    : AppTheme.darkTheme.colorScheme.surface,
                                borderRadius: BorderRadius.circular(8),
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
                                    iconName: type['icon'],
                                    size: 20,
                                    color: isSelected
                                        ? AppTheme.darkTheme.colorScheme.primary
                                        : AppTheme.darkTheme.colorScheme
                                            .onSurfaceVariant,
                                  ),
                                  SizedBox(width: 2.w),
                                  Text(
                                    type['label'],
                                    style: AppTheme
                                        .darkTheme.textTheme.bodyMedium
                                        ?.copyWith(
                                      color: isSelected
                                          ? AppTheme
                                              .darkTheme.colorScheme.primary
                                          : AppTheme
                                              .darkTheme.colorScheme.onSurface,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),

                      SizedBox(height: 4.h),

                      // Title
                      Text(
                        'Alert Title',
                        style: AppTheme.darkTheme.textTheme.titleMedium,
                      ),
                      SizedBox(height: 1.h),
                      TextField(
                        controller: _titleController,
                        decoration: InputDecoration(
                          hintText: 'Brief description of the alert',
                        ),
                        maxLength: 100,
                      ),

                      SizedBox(height: 2.h),

                      // Description
                      Text(
                        'Description',
                        style: AppTheme.darkTheme.textTheme.titleMedium,
                      ),
                      SizedBox(height: 1.h),
                      TextField(
                        controller: _descriptionController,
                        decoration: InputDecoration(
                          hintText: 'Detailed description of what you observed',
                        ),
                        maxLines: 4,
                        maxLength: 500,
                      ),

                      SizedBox(height: 2.h),

                      // Location
                      Text(
                        'Location',
                        style: AppTheme.darkTheme.textTheme.titleMedium,
                      ),
                      SizedBox(height: 1.h),
                      TextField(
                        controller: _locationController,
                        decoration: InputDecoration(
                          hintText: 'Specific location or landmark',
                          suffixIcon: IconButton(
                            onPressed: () {
                              // Handle location picker
                            },
                            icon: CustomIconWidget(
                              iconName: 'my_location',
                              size: 24,
                              color: AppTheme.darkTheme.colorScheme.primary,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 4.h),

                      // Priority Selection
                      Text(
                        'Priority Level',
                        style: AppTheme.darkTheme.textTheme.titleMedium,
                      ),
                      SizedBox(height: 2.h),
                      Row(
                        children: _priorities.map((priority) {
                          final isSelected =
                              _selectedPriority == priority['value'];
                          return Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedPriority = priority['value'];
                                });
                              },
                              child: Container(
                                margin: EdgeInsets.only(right: 2.w),
                                padding: EdgeInsets.symmetric(vertical: 1.5.h),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? priority['color'].withValues(alpha: 0.2)
                                      : AppTheme.darkTheme.colorScheme.surface,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: isSelected
                                        ? priority['color']
                                        : AppTheme.darkTheme.dividerColor,
                                  ),
                                ),
                                child: Text(
                                  priority['label'],
                                  style: AppTheme.darkTheme.textTheme.bodyMedium
                                      ?.copyWith(
                                    color: isSelected
                                        ? priority['color']
                                        : AppTheme
                                            .darkTheme.colorScheme.onSurface,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),

                      SizedBox(height: 4.h),

                      // Add Photo button
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                        decoration: BoxDecoration(
                          color: AppTheme.darkTheme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppTheme.darkTheme.dividerColor,
                          ),
                        ),
                        child: Column(
                          children: [
                            CustomIconWidget(
                              iconName: 'add_a_photo',
                              size: 32,
                              color: AppTheme
                                  .darkTheme.colorScheme.onSurfaceVariant,
                            ),
                            SizedBox(height: 1.h),
                            Text(
                              'Add Photo (Optional)',
                              style: AppTheme.darkTheme.textTheme.bodyMedium
                                  ?.copyWith(
                                color: AppTheme
                                    .darkTheme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 4.h),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
