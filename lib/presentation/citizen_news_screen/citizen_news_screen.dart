import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import './widgets/citizen_header_widget.dart';
import './widgets/social_post_widget.dart';
import './widgets/story_widget.dart';

class CitizenNewsScreen extends StatefulWidget {
  const CitizenNewsScreen({super.key});

  @override
  State<CitizenNewsScreen> createState() => _CitizenNewsScreenState();
}

class _CitizenNewsScreenState extends State<CitizenNewsScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;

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
    {
      "id": "post_3",
      "user": {
        "name": "LIVE: Police Patrol",
        "username": "@dhaka_police_live",
        "avatar":
            "https://images.pexels.com/photos/8728380/pexels-photo-8728380.jpeg?auto=compress&cs=tinysrgb&w=150",
        "isVerified": true,
      },
      "content":
          "🔴 LIVE: Night patrol in Dhanmondi area. Community safety is our priority. Report any suspicious activity.",
      "media": {
        "type": "live_video",
        "url": "assets/images/no-image.jpg",
        "thumbnail":
            "https://images.pexels.com/photos/6303773/pexels-photo-6303773.jpeg?auto=compress&cs=tinysrgb&w=800",
      },
      "timestamp": "Live now",
      "location": "Dhanmondi, Dhaka",
      "engagement": {
        "views": 2340,
        "comments": 156,
        "shares": 45,
        "likes": 567
      },
      "isLive": true,
      "category": "patrol"
    },
    {
      "id": "post_4",
      "user": {
        "name": "Community Watch BD",
        "username": "@community_watch_bd",
        "avatar":
            "https://images.pexels.com/photos/5699456/pexels-photo-5699456.jpeg?auto=compress&cs=tinysrgb&w=150",
        "isVerified": true,
      },
      "content":
          "Monthly community meeting scheduled for this Saturday. Join us to discuss neighborhood safety initiatives. 🏘️ #CommunityWatch",
      "media": {
        "type": "image",
        "url":
            "https://images.pexels.com/photos/1029599/pexels-photo-1029599.jpeg?auto=compress&cs=tinysrgb&w=800",
      },
      "timestamp": "1 day ago",
      "location": "Uttara, Dhaka",
      "engagement": {"views": 5600, "comments": 23, "shares": 89, "likes": 445},
      "isLive": false,
      "category": "community"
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
      "user": "Emergency Services",
      "avatar":
          "https://images.pexels.com/photos/5668473/pexels-photo-5668473.jpeg?auto=compress&cs=tinysrgb&w=150",
      "isViewed": false,
      "isLive": false,
    },
    {
      "id": "story_4",
      "user": "Community",
      "avatar":
          "https://images.pexels.com/photos/8728380/pexels-photo-8728380.jpeg?auto=compress&cs=tinysrgb&w=150",
      "isViewed": true,
      "isLive": false,
    },
  ];

  @override
  void initState() {
    super.initState();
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
    if (!_isLoading) {
      setState(() {
        _isLoading = true;
      });

      Future.delayed(const Duration(seconds: 1), () {
        setState(() {
          _isLoading = false;
        });
      });
    }
  }

  Future<void> _refreshContent() async {
    setState(() {
      _isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _refreshContent,
          color: AppTheme.darkTheme.colorScheme.primary,
          backgroundColor: AppTheme.darkTheme.colorScheme.surface,
          child: CustomScrollView(
            controller: _scrollController,
            slivers: [
              // Header
              const SliverToBoxAdapter(
                child: CitizenHeaderWidget(),
              ),

              // Stories Section
              SliverToBoxAdapter(
                child: Container(
                  height: 12.h,
                  margin: EdgeInsets.symmetric(vertical: 1.h),
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    itemCount: _stories.length,
                    itemBuilder: (context, index) {
                      final story = _stories[index];
                      return Padding(
                        padding: EdgeInsets.only(right: 3.w),
                        child: StoryWidget(
                          story: story,
                          onTap: () {
                            // Handle story tap
                          },
                        ),
                      );
                    },
                  ),
                ),
              ),

              // Posts Section
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    if (index >= _posts.length) {
                      return _isLoading
                          ? Container(
                              padding: EdgeInsets.all(4.w),
                              child: Center(
                                child: CircularProgressIndicator(
                                  color: AppTheme.darkTheme.colorScheme.primary,
                                ),
                              ),
                            )
                          : const SizedBox.shrink();
                    }

                    final post = _posts[index];
                    return SocialPostWidget(
                      post: post,
                      onLike: () {
                        // Handle like
                      },
                      onComment: () {
                        // Handle comment
                      },
                      onShare: () {
                        // Handle share
                      },
                      onProfile: () {
                        // Handle profile tap
                      },
                    );
                  },
                  childCount: _posts.length + (_isLoading ? 1 : 0),
                ),
              ),

              // Bottom padding
              SliverToBoxAdapter(
                child: SizedBox(height: 10.h),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
