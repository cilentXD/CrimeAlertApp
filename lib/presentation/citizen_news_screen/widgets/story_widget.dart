import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../theme/app_theme.dart';

class StoryWidget extends StatelessWidget {
  final Map<String, dynamic> story;
  final VoidCallback onTap;

  const StoryWidget({
    super.key,
    required this.story,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 16.w,
            height: 16.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: story['isViewed']
                    ? AppTheme.darkTheme.colorScheme.onSurfaceVariant
                    : AppTheme.darkTheme.colorScheme.primary,
                width: story['isLive'] ? 3.0 : 2.0,
              ),
              gradient: story['isLive']
                  ? LinearGradient(
                      colors: [
                        AppTheme.darkTheme.colorScheme.primary,
                        AppTheme.darkTheme.colorScheme.secondary,
                      ],
                    )
                  : null,
            ),
            child: Padding(
              padding: const EdgeInsets.all(2),
              child: CircleAvatar(
                backgroundImage: CachedNetworkImageProvider(story['avatar']),
              ),
            ),
          ),
          SizedBox(height: 1.h),
          Flexible(
            child: SizedBox(
              width: 16.w,
              child: Text(
                story['user'],
                style: AppTheme.darkTheme.textTheme.labelSmall?.copyWith(
                  fontSize: 10,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          if (story['isLive'])
            Container(
              margin: EdgeInsets.only(top: 0.5.h),
              padding: EdgeInsets.symmetric(horizontal: 1.w, vertical: 0.2.h),
              decoration: BoxDecoration(
                color: AppTheme.darkTheme.colorScheme.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'LIVE',
                style: AppTheme.darkTheme.textTheme.labelSmall?.copyWith(
                  fontSize: 8,
                  color: AppTheme.darkTheme.colorScheme.onPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
