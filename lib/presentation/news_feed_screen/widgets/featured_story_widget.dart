import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class FeaturedStoryWidget extends StatelessWidget {
  final Map<String, dynamic> story;
  final VoidCallback onTap;
  final VoidCallback onShare;

  const FeaturedStoryWidget({
    super.key,
    required this.story,
    required this.onTap,
    required this.onShare,
  });

  @override
  Widget build(BuildContext context) {
    final bool isEmergency = story['isEmergency'] ?? false;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 75.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: isEmergency
              ? Border.all(
                  color: AppTheme.darkTheme.colorScheme.error,
                  width: 2,
                )
              : null,
          boxShadow: [
            BoxShadow(
              color: AppTheme.darkTheme.colorScheme.shadow,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            children: [
              // Hero image
              CustomImageWidget(
                imageUrl: story['imageUrl'],
                width: 75.w,
                height: 25.h,
                fit: BoxFit.cover,
              ),

              // Gradient overlay
              Container(
                width: 75.w,
                height: 25.h,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.3),
                      Colors.black.withValues(alpha: 0.8),
                    ],
                    stops: [0.0, 0.5, 1.0],
                  ),
                ),
              ),

              // Emergency indicator
              isEmergency
                  ? Positioned(
                      top: 2.h,
                      left: 3.w,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 2.w,
                          vertical: 0.5.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.darkTheme.colorScheme.error,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CustomIconWidget(
                              iconName: 'warning',
                              color: AppTheme.darkTheme.colorScheme.onError,
                              size: 12,
                            ),
                            SizedBox(width: 1.w),
                            Text(
                              'BREAKING',
                              style: AppTheme.darkTheme.textTheme.labelSmall
                                  ?.copyWith(
                                color: AppTheme.darkTheme.colorScheme.onError,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : SizedBox.shrink(),

              // Share button
              Positioned(
                top: 2.h,
                right: 3.w,
                child: GestureDetector(
                  onTap: onShare,
                  child: Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: CustomIconWidget(
                      iconName: 'share',
                      color: AppTheme.darkTheme.colorScheme.onPrimary,
                      size: 16,
                    ),
                  ),
                ),
              ),

              // Content overlay
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.all(4.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Category badge
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 2.w,
                          vertical: 0.5.h,
                        ),
                        decoration: BoxDecoration(
                          color: _getCategoryColor(story['category']),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          story['category'],
                          style:
                              AppTheme.darkTheme.textTheme.labelSmall?.copyWith(
                            color: AppTheme.darkTheme.colorScheme.onPrimary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      SizedBox(height: 1.h),

                      // Headline
                      Text(
                        story['headline'],
                        style:
                            AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                          color: AppTheme.darkTheme.colorScheme.onPrimary,
                          fontWeight: FontWeight.bold,
                          shadows: [
                            Shadow(
                              color: Colors.black.withValues(alpha: 0.5),
                              blurRadius: 2,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),

                      SizedBox(height: 1.h),

                      // Excerpt
                      Text(
                        story['excerpt'],
                        style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                          color: AppTheme.darkTheme.colorScheme.onPrimary
                              .withValues(alpha: 0.9),
                          shadows: [
                            Shadow(
                              color: Colors.black.withValues(alpha: 0.5),
                              blurRadius: 2,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),

                      SizedBox(height: 1.h),

                      // Footer metadata
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  story['source'],
                                  style: AppTheme.darkTheme.textTheme.labelSmall
                                      ?.copyWith(
                                    color: AppTheme
                                        .darkTheme.colorScheme.secondary,
                                    fontWeight: FontWeight.w500,
                                    shadows: [
                                      Shadow(
                                        color:
                                            Colors.black.withValues(alpha: 0.5),
                                        blurRadius: 2,
                                        offset: Offset(0, 1),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 0.5.h),
                                Row(
                                  children: [
                                    Text(
                                      story['timestamp'],
                                      style: AppTheme
                                          .darkTheme.textTheme.labelSmall
                                          ?.copyWith(
                                        color: AppTheme
                                            .darkTheme.colorScheme.onPrimary
                                            .withValues(alpha: 0.8),
                                        shadows: [
                                          Shadow(
                                            color: Colors.black
                                                .withValues(alpha: 0.5),
                                            blurRadius: 2,
                                            offset: Offset(0, 1),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 2.w),
                                    Text(
                                      '•',
                                      style: AppTheme
                                          .darkTheme.textTheme.labelSmall
                                          ?.copyWith(
                                        color: AppTheme
                                            .darkTheme.colorScheme.onPrimary
                                            .withValues(alpha: 0.8),
                                      ),
                                    ),
                                    SizedBox(width: 2.w),
                                    Text(
                                      story['readTime'],
                                      style: AppTheme
                                          .darkTheme.textTheme.labelSmall
                                          ?.copyWith(
                                        color: AppTheme
                                            .darkTheme.colorScheme.onPrimary
                                            .withValues(alpha: 0.8),
                                        shadows: [
                                          Shadow(
                                            color: Colors.black
                                                .withValues(alpha: 0.5),
                                            blurRadius: 2,
                                            offset: Offset(0, 1),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // Read more indicator
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 2.w,
                              vertical: 0.5.h,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Read',
                                  style: AppTheme.darkTheme.textTheme.labelSmall
                                      ?.copyWith(
                                    color: AppTheme
                                        .darkTheme.colorScheme.onPrimary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(width: 1.w),
                                CustomIconWidget(
                                  iconName: 'arrow_forward',
                                  color:
                                      AppTheme.darkTheme.colorScheme.onPrimary,
                                  size: 12,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Breaking News':
        return AppTheme.darkTheme.colorScheme.error;
      case 'Safety Tips':
        return AppTheme.darkTheme.colorScheme.tertiary;
      case 'Community Updates':
        return AppTheme.darkTheme.colorScheme.secondary;
      case 'Police Reports':
        return AppTheme.darkTheme.colorScheme.primary;
      default:
        return AppTheme.darkTheme.colorScheme.onSurfaceVariant;
    }
  }
}
