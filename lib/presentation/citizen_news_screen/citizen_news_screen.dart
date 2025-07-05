import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/app_export.dart';
import './widgets/citizen_header_widget.dart';
import './widgets/social_post_widget.dart';
import './widgets/story_widget.dart';

// Delegate for the persistent header
class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate({
    required this.minHeight,
    required this.maxHeight,
    required this.child,
  });

  final double minHeight;
  final double maxHeight;
  final Widget child;

  @override
  double get minExtent => minHeight;

  @override
  double get maxExtent => maxHeight;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox.expand(child: child);
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return maxHeight != oldDelegate.maxHeight ||
        minHeight != oldDelegate.minHeight ||
        child != oldDelegate.child;
  }
}

class CitizenNewsScreen extends StatefulWidget {
  const CitizenNewsScreen({super.key});

  @override
  State<CitizenNewsScreen> createState() => _CitizenNewsScreenState();
}

class _CitizenNewsScreenState extends State<CitizenNewsScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;

  // Maximum number of posts to keep in memory to avoid performance issues
  static const int _maxPosts = 60;

  // Mock social media data
  final List<Map<String, dynamic>> _posts = [
    {
      "id": "post_1",
      "user": {
        "name": "Nationwide Alert",
        "username": "@nationwide_bd",
        "avatar":
            "https://images.pexels.com/photos/614810/pexels-photo-614810.jpeg?auto=compress&cs=tinysrgb&w=150",
        "isVerified": true,
      },
      "content":
          "🚨 Traffic Alert: Heavy congestion on Dhaka-Chittagong Highway near Comilla. Alternative routes recommended. Stay safe! #TrafficUpdate",
      "media": {
        "type": "video",
        "url": "assets/images/no-image.jpg",
        "thumbnail":
            "https://images.pexels.com/photos/2882234/pexels-photo-2882234.jpeg?auto=compress&cs=tinysrgb&w=800",
        "duration": "2:45"
      },
      "timestamp": "2 hours ago",
      "location": "Comilla, Bangladesh",
      "engagement": {
        "views": 15400,
        "comments": 89,
        "shares": 234,
        "likes": 1250
      },
      "isLive": false,
      "category": "traffic"
    },
    {
      "id": "post_2",
      "user": {
        "name": "Sarah Ahmed",
        "username": "@sarah_dhakaite",
        "avatar":
            "https://images.pexels.com/photos/3763188/pexels-photo-3763188.jpeg?auto=compress&cs=tinysrgb&w=150",
        "isVerified": false,
      },
      "content":
          "Witnessed a minor accident at Gulshan 2 circle. Emergency services arrived quickly. Props to our first responders! 👨‍🚒🚑",
      "media": {
        "type": "image",
        "url":
            "https://images.pexels.com/photos/5668473/pexels-photo-5668473.jpeg?auto=compress&cs=tinysrgb&w=800",
      },
      "timestamp": "4 hours ago",
      "location": "Gulshan, Dhaka",
      "engagement": {"views": 8900, "comments": 45, "shares": 67, "likes": 890},
      "isLive": false,
      "category": "incident"
    },
  ];

  final List<Map<String, dynamic>> _stories = [
    {
      "id": "story_1",
      "user": "Nationwide Alert",
      "avatar":
          "https://images.pexels.com/photos/614810/pexels-photo-614810.jpeg?auto=compress&cs=tinysrgb&w=150",
      "isViewed": false,
      "isLive": true,
    },
    {
      "id": "story_2",
      "user": "Traffic Update",
      "avatar":
          "https://images.pexels.com/photos/2882234/pexels-photo-2882234.jpeg?auto=compress&cs=tinysrgb&w=150",
      "isViewed": true,
      "isLive": false,
    },
    {
      "id": "story_3",
      "user": "Citizen Voice",
      "avatar":
          "https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg?auto=compress&cs=tinysrgb&w=150",
      "isViewed": false,
      "isLive": false,
    },
    {
      "id": "story_4",
      "user": "Daily News",
      "avatar":
          "https://images.pexels.com/photos/1043471/pexels-photo-1043471.jpeg?auto=compress&cs=tinysrgb&w=150",
      "isViewed": true,
      "isLive": false,
    },
    {
      "id": "story_5",
      "user": "Safety First",
      "avatar":
          "https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg?auto=compress&cs=tinysrgb&w=150",
      "isViewed": false,
      "isLive": false,
    },
    {
      "id": "story_6",
      "user": "Local Watch",
      "avatar":
          "https://images.pexels.com/photos/1222271/pexels-photo-1222271.jpeg?auto=compress&cs=tinysrgb&w=150",
      "isViewed": false,
      "isLive": false,
    },
    {
      "id": "story_7",
      "user": "Community Helper",
      "avatar":
          "https://images.pexels.com/photos/1239291/pexels-photo-1239291.jpeg?auto=compress&cs=tinysrgb&w=150",
      "isViewed": true,
      "isLive": false,
    },
    {
      "id": "story_8",
      "user": "City Reporter",
      "avatar":
          "https://images.pexels.com/photos/91227/pexels-photo-91227.jpeg?auto=compress&cs=tinysrgb&w=150",
      "isViewed": false,
      "isLive": false,
    },
  ];

  @override
  void initState() {
    super.initState();
    _sortStories(); // Sort stories on initial load
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _loadMoreContent();
    }
  }

  void _loadMoreContent() {
    if (_isLoading) return;

    setState(() => _isLoading = true);

    // Simulate network delay
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() {
        // Append a limited number of freshly generated dummy posts
        _posts.addAll(_generateDummyPosts(8));

        // Keep the list size under the maximum cap to prevent lag
        if (_posts.length > _maxPosts) {
          _posts.removeRange(0, _posts.length - _maxPosts);
        }
        _isLoading = false;
      });
    });
  }

  Future<void> _handleRefresh() async {
    // Simulates fetching new data
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() {
        _posts.shuffle();
        _stories
            .shuffle(); // Shuffle to get a new random order for non-live stories
        _sortStories(); // Sort to bring the live story to the front
      });
    }
  }

  void _sortStories() {
    _stories.sort((a, b) {
      final isALive = a['isLive'] as bool;
      final isBLive = b['isLive'] as bool;
      if (isALive && !isBLive) {
        return -1; // a (live) comes before b (not live)
      } else if (!isALive && isBLive) {
        return 1; // b (live) comes after a (not live)
      }
      return 0; // Keep original order for stories with same live status
    });
  }

  // Generates a list of dummy posts with unique IDs based on current time
  List<Map<String, dynamic>> _generateDummyPosts(int count) {
    return List.generate(count, (index) {
      final template = _posts[index % _posts.length];
      return {
        ...template,
        'id':
            'post_${DateTime.now().millisecondsSinceEpoch}_$index', // unique ID
      };
    });
  }

  Widget _buildLoadingIndicator() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Center(
        child: CircularProgressIndicator(
          color: AppTheme.darkTheme.colorScheme.primary,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      backgroundColor:
          const Color(0xFF1C1C1E), // Dark background for refresh indicator
      color: AppTheme.darkTheme.colorScheme.primary,
      onRefresh: _handleRefresh,
      child: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // Persistent Header
          SliverPersistentHeader(
            pinned: true,
            delegate: _SliverAppBarDelegate(
              minHeight: 8.h,
              maxHeight: 10.h,
              child: const CitizenHeaderWidget(),
            ),
          ),

          // Stories Section
          SliverToBoxAdapter(
            child: SizedBox(
              height: 10.h, // Removed top padding and reduced height
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics()),
                padding: EdgeInsets.symmetric(horizontal: 1.w),
                itemCount: _stories.length,
                itemBuilder: (context, index) {
                  final story = _stories[index];
                  // Calculate width to fit exactly 5 items
                  // Total screen width is 100.w.
                  // Total horizontal padding of the ListView is 2.w (1.w on each side).
                  // Available width for items = 100.w - 2.w = 98.w.
                  // Width per item to fit 5 = 98.w / 5 = 19.6.w.
                  return SizedBox(
                    width: 19.6.w,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 0.4.w),
                      child: StoryWidget(
                        story: story,
                        onTap: () {},
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // Posts List
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                if (index >= _posts.length) {
                  return _buildLoadingIndicator();
                }
                final post = _posts[index];
                return SocialPostWidget(
                  post: post,
                  onLike: () {},
                  onComment: () {},
                  onShare: () {},
                  onProfile: () {},
                  margin: index == 0
                      ? EdgeInsets.only(bottom: 0.4.h, left: 2.w, right: 2.w)
                      : null,
                );
              },
              childCount: _posts.length + (_isLoading ? 1 : 0),
            ),
          ),
        ],
      ),
    );
  }
}
