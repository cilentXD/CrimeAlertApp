import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../core/app_export.dart';

class SocialPostWidget extends StatelessWidget {
  final Map<String, dynamic> post;
  final VoidCallback onLike;
  final VoidCallback onComment;
  final VoidCallback onShare;
  final VoidCallback onProfile;
  final EdgeInsets? margin;

  const SocialPostWidget({
    super.key,
    required this.post,
    required this.onLike,
    required this.onComment,
    required this.onShare,
    required this.onProfile,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    final user = post['user'];
    final media = post['media'];
    final engagement = post['engagement'];

    return Container(
      margin: margin ?? EdgeInsets.symmetric(vertical: 0.4.h, horizontal: 2.w),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.75),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.primary.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context, user, post),
          _buildContent(post),
          if (media != null) _buildMedia(media),
          _buildEngagementStats(engagement),
          _buildActionButtons(engagement),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, Map<String, dynamic> user,
      Map<String, dynamic> post) {
    return Padding(
      padding: EdgeInsets.fromLTRB(3.w, 1.2.h, 2.w, 1.h),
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
                Text(
                  user['name'],
                  style: AppTheme.darkTheme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                  ),
                ),
                SizedBox(height: 0.4.h),
                Row(
                  children: [
                    Text(
                      post['timestamp'],
                      style: AppTheme.darkTheme.textTheme.bodySmall
                          ?.copyWith(fontSize: 11.sp),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 1.w),
                      child: Text('•',
                          style: AppTheme.darkTheme.textTheme.bodySmall
                              ?.copyWith(fontSize: 11.sp)),
                    ),
                    CustomIconWidget(
                      iconName: 'location_on',
                      size: 13,
                      color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                    ),
                    SizedBox(width: 1.w),
                    Flexible(
                      child: Text(
                        post['location'],
                        style: AppTheme.darkTheme.textTheme.bodySmall
                            ?.copyWith(fontSize: 11.sp),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: CustomIconWidget(
              iconName: 'more_vert',
              size: 22,
              color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(Map<String, dynamic> post) {
    return Padding(
      padding: EdgeInsets.fromLTRB(3.w, 0, 3.w, 1.2.h),
      child: Text(
        post['content'],
        style:
            AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(fontSize: 13.sp),
      ),
    );
  }

  Widget _buildMedia(Map<String, dynamic> media) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Container(
        margin: EdgeInsets.only(bottom: 1.h),
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(media['thumbnail'] ?? media['url']),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            if (media['type'] == 'video' || media['type'] == 'live_video')
              Center(
                child: Container(
                  padding: EdgeInsets.all(2.w),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    shape: BoxShape.circle,
                  ),
                  child: CustomIconWidget(
                    iconName: 'play_arrow',
                    size: 30,
                    color: Colors.white,
                  ),
                ),
              ),
            if (media['type'] == 'video' && media['duration'] != null)
              Positioned(
                bottom: 1.5.w,
                right: 1.5.w,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 1.5.w, vertical: 0.3.h),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    media['duration'],
                    style: AppTheme.darkTheme.textTheme.labelSmall?.copyWith(
                      color: Colors.white,
                      fontSize: 10.sp,
                    ),
                  ),
                ),
              ),
            Positioned(
              top: 1.5.w,
              right: 1.5.w,
              child: Container(
                padding: EdgeInsets.all(1.w),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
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
    );
  }

  Widget _buildEngagementStats(Map<String, dynamic> engagement) {
    return Padding(
      padding: EdgeInsets.fromLTRB(3.w, 0.8.h, 3.w, 0.8.h),
      child: Row(
        children: [
          Text(
            '${_formatNumber(engagement['views'])} views',
            style: AppTheme.darkTheme.textTheme.bodySmall
                ?.copyWith(fontSize: 11.sp),
          ),
          SizedBox(width: 4.w),
          Text(
            '${_formatNumber(engagement['comments'])} comments',
            style: AppTheme.darkTheme.textTheme.bodySmall
                ?.copyWith(fontSize: 11.sp),
          ),
          SizedBox(width: 4.w),
          Text(
            '${_formatNumber(engagement['shares'])} shares',
            style: AppTheme.darkTheme.textTheme.bodySmall
                ?.copyWith(fontSize: 11.sp),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(Map<String, dynamic> engagement) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: AppTheme.darkTheme.dividerColor,
            width: 0.5,
          ),
        ),
      ),
      child: Row(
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
    );
  }

  Widget _buildActionButton({
    required VoidCallback onTap,
    required String icon,
    required String label,
    required bool isActive,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 1.2.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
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
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: isActive
                      ? AppTheme.darkTheme.colorScheme.primary
                      : AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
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
