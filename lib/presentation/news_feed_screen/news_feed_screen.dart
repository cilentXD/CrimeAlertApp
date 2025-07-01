import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/featured_story_widget.dart';
import './widgets/news_card_widget.dart';
import './widgets/news_filter_widget.dart';
import './widgets/search_overlay_widget.dart';

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  bool _isLoading = false;
  bool _isSearchVisible = false;
  bool _hasError = false;
  String _selectedFilter = 'All';
  final List<String> _bookmarkedArticles = [];

  final List<String> _filterCategories = [
    'All',
    'Breaking News',
    'Safety Tips',
    'Community Updates',
    'Police Reports'
  ];

  // Mock news data
  final List<Map<String, dynamic>> _featuredStories = [
    {
      "id": "featured_1",
      "headline": "Emergency Alert System Upgraded Across Dhaka Division",
      "excerpt":
          "New real-time notification system enhances public safety response capabilities with faster incident reporting and community alerts.",
      "imageUrl":
          "https://images.pexels.com/photos/5668473/pexels-photo-5668473.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "source": "Bangladesh Safety Authority",
      "timestamp": "2 hours ago",
      "category": "Breaking News",
      "isEmergency": true,
      "readTime": "3 min read"
    },
    {
      "id": "featured_2",
      "headline": "Community Safety Initiative Reduces Crime by 40% in Gulshan",
      "excerpt":
          "Neighborhood watch programs and improved street lighting contribute to significant crime reduction in upscale residential area.",
      "imageUrl":
          "https://images.pexels.com/photos/8728380/pexels-photo-8728380.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "source": "Dhaka Metropolitan Police",
      "timestamp": "4 hours ago",
      "category": "Community Updates",
      "isEmergency": false,
      "readTime": "5 min read"
    }
  ];

  final List<Map<String, dynamic>> _newsArticles = [
    {
      "id": "news_1",
      "headline": "New Traffic Safety Measures Implemented on Major Roads",
      "excerpt":
          "Enhanced surveillance and stricter enforcement aim to reduce road accidents and improve pedestrian safety across the city.",
      "imageUrl":
          "https://images.pexels.com/photos/2882234/pexels-photo-2882234.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "source": "Traffic Police Headquarters",
      "timestamp": "6 hours ago",
      "category": "Safety Tips",
      "isEmergency": false,
      "readTime": "4 min read",
      "commentCount": 23
    },
    {
      "id": "news_2",
      "headline": "Missing Person Alert: 16-Year-Old Student from Dhanmondi",
      "excerpt":
          "Family seeks public assistance in locating teenager who disappeared while returning from school yesterday evening.",
      "imageUrl":
          "https://images.pexels.com/photos/5699456/pexels-photo-5699456.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "source": "Dhanmondi Police Station",
      "timestamp": "8 hours ago",
      "category": "Police Reports",
      "isEmergency": true,
      "readTime": "2 min read",
      "commentCount": 45
    },
    {
      "id": "news_3",
      "headline": "Home Security Tips: Protecting Your Family During Monsoon",
      "excerpt":
          "Expert advice on maintaining home security during heavy rains and power outages, including backup communication methods.",
      "imageUrl":
          "https://images.pexels.com/photos/1029599/pexels-photo-1029599.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "source": "Bangladesh Security Council",
      "timestamp": "12 hours ago",
      "category": "Safety Tips",
      "isEmergency": false,
      "readTime": "6 min read",
      "commentCount": 12
    },
    {
      "id": "news_4",
      "headline": "Community Watch Program Expands to 50 New Neighborhoods",
      "excerpt":
          "Volunteer-based safety initiative proves successful, with plans to cover additional residential areas by end of year.",
      "imageUrl":
          "https://images.pexels.com/photos/8728380/pexels-photo-8728380.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "source": "Community Safety Network",
      "timestamp": "1 day ago",
      "category": "Community Updates",
      "isEmergency": false,
      "readTime": "4 min read",
      "commentCount": 8
    },
    {
      "id": "news_5",
      "headline": "Emergency Response Time Improved by 30% with New Technology",
      "excerpt":
          "Advanced dispatch system and GPS tracking help emergency services reach incidents faster, potentially saving more lives.",
      "imageUrl":
          "https://images.pexels.com/photos/6303773/pexels-photo-6303773.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "source": "Emergency Services Department",
      "timestamp": "1 day ago",
      "category": "Breaking News",
      "isEmergency": false,
      "readTime": "5 min read",
      "commentCount": 34
    },
    {
      "id": "news_6",
      "headline":
          "Cyber Security Alert: New Phishing Scam Targets Bank Customers",
      "excerpt":
          "Police warn citizens about sophisticated online fraud attempts and provide guidelines for safe digital banking practices.",
      "imageUrl":
          "https://images.pexels.com/photos/5380664/pexels-photo-5380664.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "source": "Cyber Crime Unit",
      "timestamp": "2 days ago",
      "category": "Police Reports",
      "isEmergency": true,
      "readTime": "3 min read",
      "commentCount": 67
    }
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _loadMoreContent();
    }
  }

  Future<void> _refreshContent() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
    });
  }

  void _loadMoreContent() {
    if (!_isLoading) {
      setState(() {
        _isLoading = true;
      });

      // Simulate loading more content
      Future.delayed(const Duration(seconds: 1), () {
        setState(() {
          _isLoading = false;
        });
      });
    }
  }

  void _toggleSearch() {
    setState(() {
      _isSearchVisible = !_isSearchVisible;
      if (!_isSearchVisible) {
        _searchController.clear();
      }
    });
  }

  void _onFilterChanged(String filter) {
    setState(() {
      _selectedFilter = filter;
    });
  }

  void _toggleBookmark(String articleId) {
    setState(() {
      _bookmarkedArticles.contains(articleId)
          ? _bookmarkedArticles.remove(articleId)
          : _bookmarkedArticles.add(articleId);
    });
  }

  void _shareArticle(Map<String, dynamic> article) {
    // Simulate sharing functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing: ${article["headline"]}'),
        backgroundColor: AppTheme.darkTheme.colorScheme.secondary,
      ),
    );
  }

  void _reportContent(Map<String, dynamic> article) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkTheme.dialogBackgroundColor,
        title: Text(
          'Report Content',
          style: AppTheme.darkTheme.textTheme.titleLarge,
        ),
        content: Text(
          'Are you sure you want to report this article as inappropriate?',
          style: AppTheme.darkTheme.textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Content reported successfully'),
                  backgroundColor: AppTheme.darkTheme.colorScheme.secondary,
                ),
              );
            },
            child: Text('Report'),
          ),
        ],
      ),
    );
  }

  void _openArticleDetail(Map<String, dynamic> article) {
    // Navigate to article detail (placeholder)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening: ${article["headline"]}'),
        backgroundColor: AppTheme.darkTheme.colorScheme.secondary,
      ),
    );
  }

  List<Map<String, dynamic>> _getFilteredArticles() {
    if (_selectedFilter == 'All') {
      return _newsArticles;
    }
    return _newsArticles
        .where((article) => article['category'] == _selectedFilter)
        .toList();
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(
            iconName: 'article',
            size: 64,
            color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
          ),
          SizedBox(height: 2.h),
          Text(
            'No news available',
            style: AppTheme.darkTheme.textTheme.titleLarge,
          ),
          SizedBox(height: 1.h),
          Text(
            'Pull down to refresh and check for updates',
            style: AppTheme.darkTheme.textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 3.h),
          ElevatedButton(
            onPressed: _refreshContent,
            child: Text('Refresh'),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(
            iconName: 'wifi_off',
            size: 64,
            color: AppTheme.darkTheme.colorScheme.error,
          ),
          SizedBox(height: 2.h),
          Text(
            'Connection Error',
            style: AppTheme.darkTheme.textTheme.titleLarge,
          ),
          SizedBox(height: 1.h),
          Text(
            'Showing cached articles. Pull to refresh when connection is restored.',
            style: AppTheme.darkTheme.textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 3.h),
          ElevatedButton(
            onPressed: _refreshContent,
            child: Text('Try Again'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredArticles = _getFilteredArticles();

    return Scaffold(
      backgroundColor: AppTheme.darkTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header with search and filter
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: AppTheme.darkTheme.colorScheme.surface,
                border: Border(
                  bottom: BorderSide(
                    color: AppTheme.darkTheme.dividerColor,
                    width: 1,
                  ),
                ),
              ),
              child: Column(
                children: [
                  // Top header row
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'CRIIME News',
                          style: AppTheme.darkTheme.textTheme.headlineSmall,
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: _toggleSearch,
                            icon: CustomIconWidget(
                              iconName: _isSearchVisible ? 'close' : 'search',
                              color: AppTheme.darkTheme.colorScheme.onSurface,
                              size: 24,
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              // TODO: Implement drawer functionality
                            },
                            icon: CustomIconWidget(
                              iconName: 'menu',
                              color: AppTheme.darkTheme.colorScheme.onSurface,
                              size: 24,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  // Search overlay
                  _isSearchVisible
                      ? SearchOverlayWidget(
                          controller: _searchController,
                          onClose: _toggleSearch,
                        )
                      : SizedBox.shrink(),

                  // Filter chips
                  SizedBox(height: 1.h),
                  NewsFilterWidget(
                    categories: _filterCategories,
                    selectedFilter: _selectedFilter,
                    onFilterChanged: _onFilterChanged,
                  ),
                ],
              ),
            ),

            // Content area
            Expanded(
              child: _hasError
                  ? _buildErrorState()
                  : filteredArticles.isEmpty && !_isLoading
                      ? _buildEmptyState()
                      : RefreshIndicator(
                          onRefresh: _refreshContent,
                          color: AppTheme.darkTheme.colorScheme.primary,
                          backgroundColor:
                              AppTheme.darkTheme.colorScheme.surface,
                          child: CustomScrollView(
                            controller: _scrollController,
                            slivers: [
                              // Featured stories section
                              _selectedFilter == 'All' ||
                                      _selectedFilter == 'Breaking News'
                                  ? SliverToBoxAdapter(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.all(4.w),
                                            child: Text(
                                              'Featured Stories',
                                              style: AppTheme.darkTheme
                                                  .textTheme.titleLarge,
                                            ),
                                          ),
                                          SizedBox(
                                            height: 25.h,
                                            child: ListView.builder(
                                              scrollDirection: Axis.horizontal,
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 4.w),
                                              itemCount:
                                                  _featuredStories.length,
                                              itemBuilder: (context, index) {
                                                final story =
                                                    _featuredStories[index];
                                                return Padding(
                                                  padding: EdgeInsets.only(
                                                      right: 3.w),
                                                  child: FeaturedStoryWidget(
                                                    story: story,
                                                    onTap: () =>
                                                        _openArticleDetail(
                                                            story),
                                                    onShare: () =>
                                                        _shareArticle(story),
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                          SizedBox(height: 2.h),
                                        ],
                                      ),
                                    )
                                  : SliverToBoxAdapter(
                                      child: SizedBox.shrink()),

                              // News articles section
                              SliverToBoxAdapter(
                                child: Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 4.w),
                                  child: Text(
                                    'Latest News',
                                    style:
                                        AppTheme.darkTheme.textTheme.titleLarge,
                                  ),
                                ),
                              ),

                              SliverList(
                                delegate: SliverChildBuilderDelegate(
                                  (context, index) {
                                    if (index >= filteredArticles.length) {
                                      return _isLoading
                                          ? Container(
                                              padding: EdgeInsets.all(4.w),
                                              child: Center(
                                                child:
                                                    CircularProgressIndicator(
                                                  color: AppTheme.darkTheme
                                                      .colorScheme.primary,
                                                ),
                                              ),
                                            )
                                          : SizedBox.shrink();
                                    }

                                    final article = filteredArticles[index];
                                    return Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 4.w,
                                        vertical: 1.h,
                                      ),
                                      child: NewsCardWidget(
                                        article: article,
                                        isBookmarked: _bookmarkedArticles
                                            .contains(article['id']),
                                        onTap: () =>
                                            _openArticleDetail(article),
                                        onBookmark: () =>
                                            _toggleBookmark(article['id']),
                                        onShare: () => _shareArticle(article),
                                        onReport: () => _reportContent(article),
                                      ),
                                    );
                                  },
                                  childCount: filteredArticles.length +
                                      (_isLoading ? 1 : 0),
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
          ],
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor:
            AppTheme.darkTheme.bottomNavigationBarTheme.backgroundColor,
        selectedItemColor:
            AppTheme.darkTheme.bottomNavigationBarTheme.selectedItemColor,
        unselectedItemColor:
            AppTheme.darkTheme.bottomNavigationBarTheme.unselectedItemColor,
        currentIndex: 1, // News tab is active
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushNamed(context, '/map-screen');
              break;
            case 1:
              // Already on News Feed
              break;
            case 2:
              Navigator.pushNamed(
                  context, '/live-incident-broadcasting-screen');
              break;
            case 3:
              Navigator.pushNamed(context, '/ultra-911-emergency-screen');
              break;
            case 4:
              // Navigate to alerts (placeholder)
              break;
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'map',
              size: 24,
              color: AppTheme
                  .darkTheme.bottomNavigationBarTheme.unselectedItemColor!,
            ),
            activeIcon: CustomIconWidget(
              iconName: 'map',
              size: 24,
              color: AppTheme
                  .darkTheme.bottomNavigationBarTheme.selectedItemColor!,
            ),
            label: 'Map',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'article',
              size: 24,
              color: AppTheme
                  .darkTheme.bottomNavigationBarTheme.selectedItemColor!,
            ),
            label: 'News',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'live_tv',
              size: 24,
              color: AppTheme
                  .darkTheme.bottomNavigationBarTheme.unselectedItemColor!,
            ),
            activeIcon: CustomIconWidget(
              iconName: 'live_tv',
              size: 24,
              color: AppTheme
                  .darkTheme.bottomNavigationBarTheme.selectedItemColor!,
            ),
            label: 'Go Live',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'emergency',
              size: 24,
              color: AppTheme
                  .darkTheme.bottomNavigationBarTheme.unselectedItemColor!,
            ),
            activeIcon: CustomIconWidget(
              iconName: 'emergency',
              size: 24,
              color: AppTheme
                  .darkTheme.bottomNavigationBarTheme.selectedItemColor!,
            ),
            label: 'Ultra 911',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'notifications',
              size: 24,
              color: AppTheme
                  .darkTheme.bottomNavigationBarTheme.unselectedItemColor!,
            ),
            activeIcon: CustomIconWidget(
              iconName: 'notifications',
              size: 24,
              color: AppTheme
                  .darkTheme.bottomNavigationBarTheme.selectedItemColor!,
            ),
            label: 'Alerts',
          ),
        ],
      ),
    );
  }
}
