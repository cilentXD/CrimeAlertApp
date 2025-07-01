import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class SocialPostWidget extends StatelessWidget {
  final Map<String, dynamic> post;
  final VoidCallback onLike;
  final VoidCallback onComment;
  final VoidCallback onShare;
  final VoidCallback onProfile;

  const SocialPostWidget({
    super.key,
    required this.post,
    required this.onLike,
    required this.onComment,
    required this.onShare,
    required this.onProfile,
  });

  @override
  Widget build(BuildContext context) {
    final user = post['user'];
    final media = post['media'];
    final engagement = post['engagement'];

    return Container(
      margin: EdgeInsets.symmetric(vertical: 0.5.h),
      decoration: BoxDecoration(
        color: AppTheme.darkTheme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: AppTheme.darkTheme.dividerColor,
            width: 0.5,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Post Header
          Padding(
            padding: EdgeInsets.all(4.w),
            child: Row(
              children: [
                GestureDetector(
                  onTap: onProfile,
                  child: CircleAvatar(
                    radius: 20,
                    backgroundImage: NetworkImage(user['avatar']),
                  ),
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            user['name'],
                            style: AppTheme.darkTheme.textTheme.titleMedium
                                ?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (user['isVerified'])
                            Padding(
                              padding: EdgeInsets.only(left: 1.w),
                              child: CustomIconWidget(
                                iconName: 'verified',
                                size: 16,
                                color: AppTheme.darkTheme.colorScheme.primary,
                              ),
                            ),
                          if (post['isLive'])
                            Container(
                              margin: EdgeInsets.only(left: 2.w),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 2.w, vertical: 0.2.h),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                'LIVE',
                                style: AppTheme.darkTheme.textTheme.labelSmall
                                    ?.copyWith(
                                  fontSize: 10,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                      SizedBox(height: 0.5.h),
                      Row(
                        children: [
                          Text(
                            post['timestamp'],
                            style: AppTheme.darkTheme.textTheme.bodySmall,
                          ),
                          Text(
                            ' • ',
                            style: AppTheme.darkTheme.textTheme.bodySmall,
                          ),
                          CustomIconWidget(
                            iconName: 'location_on',
                            size: 12,
                            color:
                                AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                          ),
                          SizedBox(width: 1.w),
                          Flexible(
                            child: Text(
                              post['location'],
                              style: AppTheme.darkTheme.textTheme.bodySmall,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {
                    // Handle more options
                  },
                  icon: CustomIconWidget(
                    iconName: 'more_vert',
                    size: 20,
                    color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),

          // Post Content
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Text(
              post['content'],
              style: AppTheme.darkTheme.textTheme.bodyMedium,
            ),
          ),
          SizedBox(height: 2.h),

          // Media Content
          if (media != null)
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: media['type'] == 'video' ||
                                media['type'] == 'live_video'
                            ? NetworkImage(media['thumbnail'] ?? media['url'])
                            : NetworkImage(media['url']),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  if (media['type'] == 'video' || media['type'] == 'live_video')
                    Container(
                      color: Colors.black.withValues(alpha: 0.3),
                      child: Center(
                        child: Container(
                          padding: EdgeInsets.all(3.w),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.7),
                            shape: BoxShape.circle,
                          ),
                          child: CustomIconWidget(
                            iconName: 'play_arrow',
                            size: 32,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  if (media['type'] == 'video' && media['duration'] != null)
                    Positioned(
                      bottom: 2.w,
                      right: 2.w,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 2.w, vertical: 0.5.h),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          media['duration'],
                          style:
                              AppTheme.darkTheme.textTheme.labelSmall?.copyWith(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    top: 2.w,
                    right: 2.w,
                    child: Container(
                      padding: EdgeInsets.all(1.5.w),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.7),
                        shape: BoxShape.circle,
                      ),
                      child: CustomIconWidget(
                        iconName: 'volume_off',
                        size: 20,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // Engagement Stats
          Padding(
            padding: EdgeInsets.all(4.w),
            child: Row(
              children: [
                Text(
                  '${_formatNumber(engagement['views'])} views',
                  style: AppTheme.darkTheme.textTheme.bodySmall,
                ),
                SizedBox(width: 4.w),
                Text(
                  '${_formatNumber(engagement['comments'])} comments',
                  style: AppTheme.darkTheme.textTheme.bodySmall,
                ),
                SizedBox(width: 4.w),
                Text(
                  '${_formatNumber(engagement['shares'])} shares',
                  style: AppTheme.darkTheme.textTheme.bodySmall,
                ),
              ],
            ),
          ),

          // Action Buttons
          Container(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: AppTheme.darkTheme.dividerColor,
                  width: 0.5,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionButton(
                  onTap: onLike,
                  icon: 'thumb_up',
                  label: _formatNumber(engagement['likes']),
                  isActive: false,
                ),
                _buildActionButton(
                  onTap: onComment,
                  icon: 'chat_bubble_outline',
                  label: 'Comment',
                  isActive: false,
                ),
                _buildActionButton(
                  onTap: onShare,
                  icon: 'share',
                  label: 'Share',
                  isActive: false,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required VoidCallback onTap,
    required String icon,
    required String label,
    required bool isActive,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: icon,
              size: 20,
              color: isActive
                  ? AppTheme.darkTheme.colorScheme.primary
                  : AppTheme.darkTheme.colorScheme.onSurfaceVariant,
            ),
            SizedBox(width: 2.w),
            Text(
              label,
              style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                color: isActive
                    ? AppTheme.darkTheme.colorScheme.primary
                    : AppTheme.darkTheme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatNumber(int number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    }
    return number.toString();
  }
}
