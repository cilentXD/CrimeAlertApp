import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class EmergencyContactsWidget extends StatelessWidget {
  final List<Map<String, dynamic>> contacts;

  const EmergencyContactsWidget({
    super.key,
    required this.contacts,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color:
                  AppTheme.darkTheme.colorScheme.error.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.darkTheme.colorScheme.error,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                CustomIconWidget(
                  iconName: 'emergency',
                  size: 32,
                  color: AppTheme.darkTheme.colorScheme.error,
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Emergency Contacts',
                        style:
                            AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
                          color: AppTheme.darkTheme.colorScheme.error,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Quick access to emergency services',
                        style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                          color: AppTheme.darkTheme.colorScheme.error,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 3.h),

          // Emergency contacts list
          ...contacts.map((contact) => _buildContactCard(context, contact)),

          SizedBox(height: 3.h),

          // Personal emergency contacts section
          Text(
            'Personal Emergency Contacts',
            style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 2.h),

          Container(
            width: double.infinity,
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: AppTheme.darkTheme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.darkTheme.dividerColor,
                width: 1,
              ),
            ),
            child: Column(
              children: [
                CustomIconWidget(
                  iconName: 'person_add',
                  size: 32,
                  color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                ),
                SizedBox(height: 2.h),
                Text(
                  'Add Personal Emergency Contacts',
                  style: AppTheme.darkTheme.textTheme.titleMedium,
                ),
                SizedBox(height: 1.h),
                Text(
                  'Set up contacts for family members, friends, or doctors',
                  style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 2.h),
                ElevatedButton(
                  onPressed: () {
                    // Handle add contact
                  },
                  child: Text('Add Contact'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactCard(BuildContext context, Map<String, dynamic> contact) {
    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      decoration: BoxDecoration(
        color: AppTheme.darkTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.darkTheme.dividerColor,
          width: 1,
        ),
      ),
      child: ListTile(
        isThreeLine: true,
        minLeadingWidth: 0,
        contentPadding: EdgeInsets.symmetric(vertical: 0.5.h, horizontal: 3.w),
        leading: Container(
          padding: EdgeInsets.all(3.w),
          decoration: BoxDecoration(
            color: contact['color'].withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: CustomIconWidget(
            iconName: contact['icon'],
            size: 24,
            color: contact['color'],
          ),
        ),
        title: Text(
          contact['name'],
          style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 0.5.h),
            Text(
              contact['description'],
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
              ),
            ),
            SizedBox(height: 1.h),
            Row(
              children: [
                CustomIconWidget(
                  iconName: 'phone',
                  size: 16,
                  color: AppTheme.darkTheme.colorScheme.primary,
                ),
                SizedBox(width: 2.w),
                Expanded(
                  child: Text(
                    contact['number'],
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                      color: AppTheme.darkTheme.colorScheme.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: InkWell(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Calling ${contact['number']}...'),
                backgroundColor: contact['color'],
              ),
            );
          },
          borderRadius: BorderRadius.circular(24),
          child: Container(
            padding: EdgeInsets.all(1.w),
            decoration: BoxDecoration(
              color: contact['color'],
              shape: BoxShape.circle,
            ),
            child: CustomIconWidget(
              iconName: 'call',
              size: 18,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
