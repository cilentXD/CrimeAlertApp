import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class IncidentDescriptionWidget extends StatelessWidget {
  final TextEditingController controller;
  final Function(String) onChanged;

  const IncidentDescriptionWidget({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Incident Description *',
              style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                color: AppTheme.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(width: 2.w),
            GestureDetector(
              onTap: () {
                // Voice-to-text functionality
                _showVoiceInputDialog(context);
              },
              child: Container(
                padding: EdgeInsets.all(1.w),
                decoration: BoxDecoration(
                  color: AppTheme.infoBlue.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: CustomIconWidget(
                  iconName: 'mic',
                  color: AppTheme.infoBlue,
                  size: 16,
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 2.h),

        Container(
          decoration: BoxDecoration(
            color: AppTheme.darkTheme.colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppTheme.borderSubtle,
              width: 1,
            ),
          ),
          child: TextField(
            controller: controller,
            onChanged: onChanged,
            maxLines: 6,
            maxLength: 500,
            style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textPrimary,
            ),
            decoration: InputDecoration(
              hintText:
                  'Describe what happened, when, and any other relevant details...',
              hintStyle: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(4.w),
              counterStyle: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
          ),
        ),

        SizedBox(height: 1.h),

        // Quick Templates
        Wrap(
          spacing: 2.w,
          runSpacing: 1.h,
          children: [
            _QuickTemplateChip(
              label: 'Ongoing incident',
              onTap: () => _insertTemplate(
                  controller, 'This incident is currently ongoing. '),
            ),
            _QuickTemplateChip(
              label: 'Multiple people',
              onTap: () =>
                  _insertTemplate(controller, 'Multiple people involved. '),
            ),
            _QuickTemplateChip(
              label: 'Need immediate help',
              onTap: () => _insertTemplate(
                  controller, 'Immediate assistance required. '),
            ),
          ],
        ),
      ],
    );
  }

  void _insertTemplate(TextEditingController controller, String template) {
    final currentText = controller.text;
    final newText = currentText.isEmpty ? template : '$currentText$template';
    controller.text = newText;
    controller.selection = TextSelection.fromPosition(
      TextPosition(offset: newText.length),
    );
    onChanged(newText);
  }

  void _showVoiceInputDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkTheme.colorScheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Row(
          children: [
            CustomIconWidget(
              iconName: 'mic',
              color: AppTheme.accentRed,
              size: 24,
            ),
            SizedBox(width: 2.w),
            Text(
              'Voice Input',
              style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
                color: AppTheme.textPrimary,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 20.w,
              height: 20.w,
              decoration: BoxDecoration(
                color: AppTheme.accentRed.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: CustomIconWidget(
                iconName: 'mic',
                color: AppTheme.accentRed,
                size: 32,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              'Listening...',
              style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Simulate voice input
              final voiceText =
                  'There was a suspicious person near the park entrance around 8 PM.';
              controller.text = controller.text + voiceText;
              onChanged(controller.text);
            },
            child: Text('Done'),
          ),
        ],
      ),
    );
  }
}

class _QuickTemplateChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _QuickTemplateChip({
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
        child: Text(
          label,
          style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
            color: AppTheme.textSecondary,
          ),
        ),
      ),
    );
  }
}
