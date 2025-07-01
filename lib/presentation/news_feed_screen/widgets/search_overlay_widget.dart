import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class SearchOverlayWidget extends StatefulWidget {
  final TextEditingController controller;
  final VoidCallback onClose;

  const SearchOverlayWidget({
    super.key,
    required this.controller,
    required this.onClose,
  });

  @override
  State<SearchOverlayWidget> createState() => _SearchOverlayWidgetState();
}

class _SearchOverlayWidgetState extends State<SearchOverlayWidget> {
  final List<String> _recentSearches = [
    'Missing person Dhanmondi',
    'Traffic safety',
    'Community watch',
    'Emergency alert',
  ];

  final List<String> _trendingTopics = [
    'Cyber security alert',
    'Monsoon safety tips',
    'Emergency response',
    'Community updates',
    'Police reports',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search input field
          Container(
            margin: EdgeInsets.symmetric(vertical: 1.h),
            child: TextField(
              controller: widget.controller,
              autofocus: true,
              style: AppTheme.darkTheme.textTheme.bodyMedium,
              decoration: InputDecoration(
                hintText: 'Search news, alerts, safety tips...',
                hintStyle: AppTheme.darkTheme.inputDecorationTheme.hintStyle,
                prefixIcon: Padding(
                  padding: EdgeInsets.all(3.w),
                  child: CustomIconWidget(
                    iconName: 'search',
                    color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                    size: 20,
                  ),
                ),
                suffixIcon: widget.controller.text.isNotEmpty
                    ? IconButton(
                        onPressed: () {
                          widget.controller.clear();
                          setState(() {});
                        },
                        icon: CustomIconWidget(
                          iconName: 'clear',
                          color:
                              AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                          size: 20,
                        ),
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: AppTheme.darkTheme.colorScheme.outline,
                    width: 1,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: AppTheme.darkTheme.colorScheme.outline,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: AppTheme.darkTheme.colorScheme.primary,
                    width: 2,
                  ),
                ),
                filled: true,
                fillColor: AppTheme.darkTheme.colorScheme.surface,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 4.w,
                  vertical: 2.h,
                ),
              ),
              onChanged: (value) {
                setState(() {});
              },
              onSubmitted: (value) {
                if (value.trim().isNotEmpty) {
                  _performSearch(value.trim());
                }
              },
            ),
          ),

          // Search suggestions
          widget.controller.text.isEmpty
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Recent searches
                    _recentSearches.isNotEmpty
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(vertical: 1.h),
                                child: Row(
                                  children: [
                                    CustomIconWidget(
                                      iconName: 'history',
                                      color: AppTheme.darkTheme.colorScheme
                                          .onSurfaceVariant,
                                      size: 16,
                                    ),
                                    SizedBox(width: 2.w),
                                    Text(
                                      'Recent Searches',
                                      style: AppTheme
                                          .darkTheme.textTheme.labelMedium
                                          ?.copyWith(
                                        color: AppTheme.darkTheme.colorScheme
                                            .onSurfaceVariant,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Spacer(),
                                    TextButton(
                                      onPressed: () {
                                        setState(() {
                                          _recentSearches.clear();
                                        });
                                      },
                                      child: Text(
                                        'Clear',
                                        style: AppTheme
                                            .darkTheme.textTheme.labelSmall
                                            ?.copyWith(
                                          color: AppTheme
                                              .darkTheme.colorScheme.secondary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              ..._recentSearches
                                  .map((search) => _buildSearchSuggestion(
                                        search,
                                        'history',
                                        () => _performSearch(search),
                                      )),
                            ],
                          )
                        : SizedBox.shrink(),

                    SizedBox(height: 2.h),

                    // Trending topics
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 1.h),
                          child: Row(
                            children: [
                              CustomIconWidget(
                                iconName: 'trending_up',
                                color: AppTheme.darkTheme.colorScheme.tertiary,
                                size: 16,
                              ),
                              SizedBox(width: 2.w),
                              Text(
                                'Trending Topics',
                                style: AppTheme.darkTheme.textTheme.labelMedium
                                    ?.copyWith(
                                  color: AppTheme
                                      .darkTheme.colorScheme.onSurfaceVariant,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        ..._trendingTopics
                            .take(3)
                            .map((topic) => _buildSearchSuggestion(
                                  topic,
                                  'trending_up',
                                  () => _performSearch(topic),
                                )),
                      ],
                    ),
                  ],
                )
              : SizedBox.shrink(),
        ],
      ),
    );
  }

  Widget _buildSearchSuggestion(
      String text, String iconName, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
        child: Row(
          children: [
            CustomIconWidget(
              iconName: iconName,
              color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
              size: 16,
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Text(
                text,
                style: AppTheme.darkTheme.textTheme.bodyMedium,
              ),
            ),
            CustomIconWidget(
              iconName: 'north_west',
              color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  void _performSearch(String query) {
    // Add to recent searches if not already present
    if (!_recentSearches.contains(query)) {
      setState(() {
        _recentSearches.insert(0, query);
        if (_recentSearches.length > 5) {
          _recentSearches.removeLast();
        }
      });
    }

    // Perform search (placeholder implementation)
    widget.onClose();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Searching for: $query'),
        backgroundColor: AppTheme.darkTheme.colorScheme.secondary,
      ),
    );
  }
}
