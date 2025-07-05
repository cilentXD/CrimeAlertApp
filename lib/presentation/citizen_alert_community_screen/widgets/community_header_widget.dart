import 'dart:ui';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../core/app_export.dart';

class CommunityHeaderWidget extends StatelessWidget {
  final VoidCallback onCreateAlert;

  const CommunityHeaderWidget({
    super.key,
    required this.onCreateAlert,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
          color: Colors.black.withOpacity(0.3),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Alert Community',
                          style:
                              AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 0.5.h),
                        Text(
                          'Stay connected with your neighborhood',
                          style:
                              AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                            color:
                                AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: onCreateAlert,
                    icon: CustomIconWidget(
                      iconName: 'add_alert',
                      size: 20,
                      color: Colors.white,
                    ),
                    label: const Text('New Alert'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.darkTheme.colorScheme.primary,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                          horizontal: 4.w, vertical: 1.5.h),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 2.h),

              // Quick stats
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatItem('Active Alerts', '24',
                      AppTheme.darkTheme.colorScheme.error),
                  _buildStatItem('Community Members', '1.2K',
                      AppTheme.darkTheme.colorScheme.secondary),
                  _buildStatItem('Resolved Today', '8', AppTheme.successGreen),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 0.5.h),
        Text(
          label,
          style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
            color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
