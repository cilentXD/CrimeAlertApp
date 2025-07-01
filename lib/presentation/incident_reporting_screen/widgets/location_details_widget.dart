import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class LocationDetailsWidget extends StatelessWidget {
  final TextEditingController controller;
  final bool isExpanded;
  final Function(bool) onExpandChanged;

  const LocationDetailsWidget({
    super.key,
    required this.controller,
    required this.isExpanded,
    required this.onExpandChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.darkTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.borderSubtle,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => onExpandChanged(!isExpanded),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(4.w),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'add_location',
                    color: AppTheme.infoBlue,
                    size: 20,
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Text(
                      'Add Location Details',
                      style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                        color: AppTheme.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  CustomIconWidget(
                    iconName: isExpanded ? 'expand_less' : 'expand_more',
                    color: AppTheme.textSecondary,
                    size: 24,
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded) ...[
            Container(
              width: double.infinity,
              height: 1,
              color: AppTheme.borderSubtle,
            ),
            Padding(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Specific Address or Landmark',
                    style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),

                  SizedBox(height: 2.h),

                  TextField(
                    controller: controller,
                    maxLines: 3,
                    style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textPrimary,
                    ),
                    decoration: InputDecoration(
                      hintText:
                          'e.g., Near Dhanmondi Lake, 3rd floor of building, behind the mosque...',
                      hintStyle:
                          AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: AppTheme.borderSubtle,
                          width: 1,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: AppTheme.borderSubtle,
                          width: 1,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: AppTheme.infoBlue,
                          width: 2,
                        ),
                      ),
                      filled: true,
                      fillColor:
                          AppTheme.darkTheme.colorScheme.primaryContainer,
                      contentPadding: EdgeInsets.all(3.w),
                    ),
                  ),

                  SizedBox(height: 3.h),

                  // Quick Location Suggestions
                  Text(
                    'Quick Suggestions',
                    style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),

                  SizedBox(height: 1.h),

                  Wrap(
                    spacing: 2.w,
                    runSpacing: 1.h,
                    children: [
                      _LocationSuggestionChip(
                        label: 'Main entrance',
                        onTap: () => _insertSuggestion('Main entrance'),
                      ),
                      _LocationSuggestionChip(
                        label: 'Parking area',
                        onTap: () => _insertSuggestion('Parking area'),
                      ),
                      _LocationSuggestionChip(
                        label: 'Near bus stop',
                        onTap: () => _insertSuggestion('Near bus stop'),
                      ),
                      _LocationSuggestionChip(
                        label: 'Behind building',
                        onTap: () => _insertSuggestion('Behind building'),
                      ),
                      _LocationSuggestionChip(
                        label: 'Ground floor',
                        onTap: () => _insertSuggestion('Ground floor'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _insertSuggestion(String suggestion) {
    final currentText = controller.text;
    final newText =
        currentText.isEmpty ? suggestion : '$currentText, $suggestion';
    controller.text = newText;
    controller.selection = TextSelection.fromPosition(
      TextPosition(offset: newText.length),
    );
  }
}

class _LocationSuggestionChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _LocationSuggestionChip({
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
        decoration: BoxDecoration(
          color: AppTheme.darkTheme.colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppTheme.borderSubtle,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
            SizedBox(width: 1.w),
            CustomIconWidget(
              iconName: 'add',
              color: AppTheme.textSecondary,
              size: 14,
            ),
          ],
        ),
      ),
    );
  }
}
