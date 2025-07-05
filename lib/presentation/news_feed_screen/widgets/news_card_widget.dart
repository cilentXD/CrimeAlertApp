import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../core/app_export.dart';

class NewsCardWidget extends StatelessWidget {
  final Map<String, dynamic> article;
  final bool isBookmarked;
  final VoidCallback onTap;
  final VoidCallback onShare;
  final VoidCallback onBookmark;
  final VoidCallback? onReport;

  const NewsCardWidget({
    super.key,
    required this.article,
    required this.isBookmarked,
    required this.onTap,
    required this.onShare,
    required this.onBookmark,
    this.onReport,
  });

  @override
  Widget build(BuildContext context) {
    final bool isEmergency = article['isEmergency'] ?? false;

    return Dismissible(
      key: Key(article['id']),
      direction: DismissDirection.horizontal,
      background: Container(
        decoration: BoxDecoration(
          color: AppTheme.darkTheme.colorScheme.secondary,
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.centerLeft,
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        child: Row(
          children: [
            CustomIconWidget(
              iconName: 'share',
              color: AppTheme.darkTheme.colorScheme.onSecondary,
              size: 24,
            ),
            SizedBox(width: 2.w),
            Text(
              'Share',
              style: AppTheme.darkTheme.textTheme.labelLarge?.copyWith(
                color: AppTheme.darkTheme.colorScheme.onSecondary,
              ),
            ),
          ],
        ),
      ),
      secondaryBackground: Container(
        decoration: BoxDecoration(
          color: AppTheme.darkTheme.colorScheme.tertiary,
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.centerRight,
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              'Save',
              style: AppTheme.darkTheme.textTheme.labelLarge?.copyWith(
                color: AppTheme.darkTheme.colorScheme.onTertiary,
              ),
            ),
            SizedBox(width: 2.w),
            CustomIconWidget(
              iconName: isBookmarked ? 'bookmark' : 'bookmark_border',
              color: AppTheme.darkTheme.colorScheme.onTertiary,
              size: 24,
            ),
          ],
        ),
      ),
      onDismissed: (direction) {
        if (direction == DismissDirection.startToEnd) {
          onShare();
        } else {
          onBookmark();
        }
      },
      child: GestureDetector(
        onTap: onTap,
        onLongPress: () => _showContextMenu(context),
        child: Container(
          decoration: BoxDecoration(
            color: AppTheme.darkTheme.cardColor,
            borderRadius: BorderRadius.circular(8),
            border: isEmergency
                ? Border.all(
                    color: AppTheme.darkTheme.colorScheme.error,
                    width: 2,
                  )
                : null,
            boxShadow: [
              BoxShadow(
                color: AppTheme.darkTheme.colorScheme.shadow.withOpacity(0.5),
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Green Gradient Border
                  if (!isEmergency)
                    Container(
                      width: 5,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.green.shade600,
                            Colors.green.shade400
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Emergency indicator
                        if (isEmergency)
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                                horizontal: 4.w, vertical: 1.h),
                            decoration: BoxDecoration(
                              color: AppTheme.darkTheme.colorScheme.error,
                            ),
                            child: Row(
                              children: [
                                CustomIconWidget(
                                  iconName: 'warning',
                                  color: AppTheme.darkTheme.colorScheme.onError,
                                  size: 16,
                                ),
                                SizedBox(width: 2.w),
                                Text(
                                  'EMERGENCY ALERT',
                                  style: AppTheme.darkTheme.textTheme.labelSmall
                                      ?.copyWith(
                                    color:
                                        AppTheme.darkTheme.colorScheme.onError,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),

                        // Main content
                        Padding(
                          padding: EdgeInsets.all(4.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Article image and content
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Thumbnail image
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(6),
                                    child: CustomImageWidget(
                                      imageUrl: article['imageUrl'],
                                      width: 20.w,
                                      height: 15.w,
                                      fit: BoxFit.cover,
                                    ),
                                  ),

                                  SizedBox(width: 3.w),

                                  // Content
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Category badge
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 2.w,
                                            vertical: 0.5.h,
                                          ),
                                          decoration: BoxDecoration(
                                            color: _getCategoryColor(
                                                article['category']),
                                            borderRadius:
                                                BorderRadius.circular(4),
                                          ),
                                          child: Text(
                                            article['category'],
                                            style: AppTheme
                                                .darkTheme.textTheme.labelSmall
                                                ?.copyWith(
                                              color: AppTheme.darkTheme
                                                  .colorScheme.onPrimary,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),

                                        SizedBox(height: 1.h),

                                        // Headline
                                        Text(
                                          article['headline'],
                                          style: AppTheme
                                              .darkTheme.textTheme.titleMedium
                                              ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                          ),
                                          maxLines: 3,
                                          overflow: TextOverflow.ellipsis,
                                        ),

                                        SizedBox(height: 1.h),

                                        // Excerpt
                                        Text(
                                          article['excerpt'],
                                          style: AppTheme
                                              .darkTheme.textTheme.bodySmall,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 2.h),

                              // Footer with metadata and actions
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  // Source and metadata
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          article['source'],
                                          style: AppTheme
                                              .darkTheme.textTheme.labelMedium
                                              ?.copyWith(
                                            color: AppTheme.darkTheme
                                                .colorScheme.secondary,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        SizedBox(height: 1.h),
                                        // Using Wrap for compact metadata
                                        Wrap(
                                          spacing: 8.0, // Horizontal space
                                          crossAxisAlignment:
                                              WrapCrossAlignment.center,
                                          children: [
                                            Text(article['timestamp'],
                                                style: AppTheme.darkTheme
                                                    .textTheme.labelSmall),
                                            Text('•',
                                                style: AppTheme.darkTheme
                                                    .textTheme.labelSmall),
                                            Text(article['readTime'],
                                                style: AppTheme.darkTheme
                                                    .textTheme.labelSmall),
                                            if (article['commentCount'] !=
                                                null) ...[
                                              Text('•',
                                                  style: AppTheme.darkTheme
                                                      .textTheme.labelSmall),
                                              Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  CustomIconWidget(
                                                    iconName: 'comment',
                                                    size: 12,
                                                    color: AppTheme
                                                        .darkTheme
                                                        .colorScheme
                                                        .onSurfaceVariant,
                                                  ),
                                                  SizedBox(width: 4.0),
                                                  Text(
                                                    '${article['commentCount']}',
                                                    style: AppTheme.darkTheme
                                                        .textTheme.labelSmall,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Action buttons with constrained size
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SizedBox(
                                        width: 32,
                                        height: 32,
                                        child: IconButton(
                                          padding: EdgeInsets.zero,
                                          iconSize: 20,
                                          onPressed: onBookmark,
                                          icon: CustomIconWidget(
                                            iconName: isBookmarked
                                                ? 'bookmark'
                                                : 'bookmark_border',
                                            color: isBookmarked
                                                ? AppTheme.darkTheme.colorScheme
                                                    .tertiary
                                                : AppTheme.darkTheme.colorScheme
                                                    .onSurfaceVariant,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 4),
                                      SizedBox(
                                        width: 32,
                                        height: 32,
                                        child: IconButton(
                                          padding: EdgeInsets.zero,
                                          iconSize: 20,
                                          onPressed: onShare,
                                          icon: CustomIconWidget(
                                            iconName: 'share',
                                            color: AppTheme.darkTheme
                                                .colorScheme.onSurfaceVariant,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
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

  void _showContextMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.darkTheme.bottomSheetTheme.backgroundColor,
      shape: AppTheme.darkTheme.bottomSheetTheme.shape,
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 10.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: AppTheme.darkTheme.dividerColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 2.h),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'share',
                color: AppTheme.darkTheme.colorScheme.onSurface,
                size: 24,
              ),
              title: Text(
                'Share Article',
                style: AppTheme.darkTheme.textTheme.bodyLarge,
              ),
              onTap: () {
                Navigator.pop(context);
                onShare();
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: isBookmarked ? 'bookmark' : 'bookmark_border',
                color: AppTheme.darkTheme.colorScheme.onSurface,
                size: 24,
              ),
              title: Text(
                isBookmarked ? 'Remove Bookmark' : 'Save Article',
                style: AppTheme.darkTheme.textTheme.bodyLarge,
              ),
              onTap: () {
                Navigator.pop(context);
                onBookmark();
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'report',
                color: AppTheme.darkTheme.colorScheme.error,
                size: 24,
              ),
              title: Text(
                'Report Inappropriate Content',
                style: AppTheme.darkTheme.textTheme.bodyLarge?.copyWith(
                  color: AppTheme.darkTheme.colorScheme.error,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                onReport?.call();
              },
            ),
            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }
}
