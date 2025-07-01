import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/alert_filter_widget.dart';
import './widgets/alert_item_widget.dart';
import './widgets/alerts_header_widget.dart';

class CitizenAlertsScreen extends StatefulWidget {
  const CitizenAlertsScreen({super.key});

  @override
  State<CitizenAlertsScreen> createState() => _CitizenAlertsScreenState();
}

class _CitizenAlertsScreenState extends State<CitizenAlertsScreen> {
  final ScrollController _scrollController = ScrollController();
  String _selectedFilter = 'All';
  bool _showOnlyUnread = false;

  final List<String> _filterOptions = [
    'All',
    'Emergency',
    'Traffic',
    'Weather',
    'Community',
    'Safety',
  ];

  final List<Map<String, dynamic>> _alerts = [
    {
      "id": "alert_1",
      "type": "emergency",
      "title": "Severe Weather Warning",
      "message":
          "Heavy rainfall and thunderstorm expected in Dhaka division. Stay indoors and avoid unnecessary travel.",
      "timestamp": "5 mins ago",
      "source": "Bangladesh Meteorological Department",
      "priority": "critical",
      "isRead": false,
      "location": "Dhaka Division",
      "actions": ["View Details", "Share", "Dismiss"],
      "icon": "thunderstorm",
      "color": Colors.red
    },
    {
      "id": "alert_2",
      "type": "traffic",
      "title": "Major Road Closure",
      "message":
          "Gulshan Avenue closed due to emergency road repairs. Expected duration: 4 hours. Use alternative routes.",
      "timestamp": "15 mins ago",
      "source": "Dhaka Traffic Police",
      "priority": "high",
      "isRead": false,
      "location": "Gulshan Avenue",
      "actions": ["View Map", "Alternative Routes", "Dismiss"],
      "icon": "traffic",
      "color": Colors.orange
    },
    {
      "id": "alert_3",
      "type": "community",
      "title": "Community Safety Meeting",
      "message":
          "Monthly neighborhood watch meeting scheduled for tomorrow at 7 PM. Discuss recent security improvements.",
      "timestamp": "2 hours ago",
      "source": "Gulshan Community Watch",
      "priority": "medium",
      "isRead": true,
      "location": "Gulshan Community Center",
      "actions": ["RSVP", "Details", "Dismiss"],
      "icon": "groups",
      "color": Colors.blue
    },
    {
      "id": "alert_4",
      "type": "safety",
      "title": "Area Security Update",
      "message":
          "Increased police patrol in your area following recent incidents. Report any suspicious activity immediately.",
      "timestamp": "4 hours ago",
      "source": "Dhanmondi Police Station",
      "priority": "medium",
      "isRead": true,
      "location": "Dhanmondi Area",
      "actions": ["Report Activity", "Contact Police", "Dismiss"],
      "icon": "security",
      "color": Colors.green
    },
    {
      "id": "alert_5",
      "type": "emergency",
      "title": "Medical Emergency Alert",
      "message":
          "Blood donation drive for critical patient. O+ blood type urgently needed at Dhaka Medical College.",
      "timestamp": "6 hours ago",
      "source": "Dhaka Medical College Hospital",
      "priority": "high",
      "isRead": false,
      "location": "Dhaka Medical College",
      "actions": ["Donate", "Share", "Dismiss"],
      "icon": "local_hospital",
      "color": Colors.red
    },
    {
      "id": "alert_6",
      "type": "weather",
      "title": "Air Quality Alert",
      "message":
          "Air quality index is unhealthy. Limit outdoor activities and wear masks when going outside.",
      "timestamp": "1 day ago",
      "source": "Department of Environment",
      "priority": "medium",
      "isRead": true,
      "location": "Dhaka City",
      "actions": ["View AQI", "Health Tips", "Dismiss"],
      "icon": "air",
      "color": Colors.amber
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
    // Handle infinite scroll if needed
  }

  List<Map<String, dynamic>> _getFilteredAlerts() {
    List<Map<String, dynamic>> filtered = _alerts;

    if (_selectedFilter != 'All') {
      filtered = filtered
          .where((alert) => alert['type'] == _selectedFilter.toLowerCase())
          .toList();
    }

    if (_showOnlyUnread) {
      filtered = filtered.where((alert) => !alert['isRead']).toList();
    }

    return filtered;
  }

  void _onFilterChanged(String filter) {
    setState(() {
      _selectedFilter = filter;
    });
  }

  void _toggleUnreadFilter() {
    setState(() {
      _showOnlyUnread = !_showOnlyUnread;
    });
  }

  void _markAllAsRead() {
    setState(() {
      for (var alert in _alerts) {
        alert['isRead'] = true;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('All alerts marked as read'),
        backgroundColor: AppTheme.darkTheme.colorScheme.secondary,
      ),
    );
  }

  void _onAlertAction(String alertId, String action) {
    final alert = _alerts.firstWhere((a) => a['id'] == alertId);

    if (action == 'Dismiss') {
      setState(() {
        _alerts.removeWhere((a) => a['id'] == alertId);
      });
    } else {
      // Mark as read when any action is taken
      setState(() {
        alert['isRead'] = true;
      });
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$action: ${alert['title']}'),
        backgroundColor: AppTheme.darkTheme.colorScheme.secondary,
      ),
    );
  }

  Future<void> _refreshAlerts() async {
    await Future.delayed(const Duration(seconds: 2));
    // Simulate refresh
  }

  @override
  Widget build(BuildContext context) {
    final filteredAlerts = _getFilteredAlerts();
    final unreadCount = _alerts.where((alert) => !alert['isRead']).length;

    return Scaffold(
      backgroundColor: AppTheme.darkTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            AlertsHeaderWidget(
              unreadCount: unreadCount,
              onMarkAllRead: _markAllAsRead,
              showOnlyUnread: _showOnlyUnread,
              onToggleUnread: _toggleUnreadFilter,
            ),

            // Filter
            AlertFilterWidget(
              options: _filterOptions,
              selectedFilter: _selectedFilter,
              onFilterChanged: _onFilterChanged,
            ),

            // Alerts List
            Expanded(
              child: filteredAlerts.isEmpty
                  ? _buildEmptyState()
                  : RefreshIndicator(
                      onRefresh: _refreshAlerts,
                      color: AppTheme.darkTheme.colorScheme.primary,
                      backgroundColor: AppTheme.darkTheme.colorScheme.surface,
                      child: ListView.builder(
                        controller: _scrollController,
                        padding: EdgeInsets.symmetric(
                            horizontal: 4.w, vertical: 2.h),
                        itemCount: filteredAlerts.length,
                        itemBuilder: (context, index) {
                          final alert = filteredAlerts[index];
                          return AlertItemWidget(
                            alert: alert,
                            onAction: (action) =>
                                _onAlertAction(alert['id'], action),
                            onTap: () {
                              // Mark as read and show details
                              setState(() {
                                alert['isRead'] = true;
                              });
                              _showAlertDetails(alert);
                            },
                          );
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(
            iconName:
                _showOnlyUnread ? 'mark_email_read' : 'notifications_none',
            size: 64,
            color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
          ),
          SizedBox(height: 2.h),
          Text(
            _showOnlyUnread ? 'No unread alerts' : 'No alerts found',
            style: AppTheme.darkTheme.textTheme.titleLarge,
          ),
          SizedBox(height: 1.h),
          Text(
            _showOnlyUnread
                ? 'All caught up! You have no unread alerts.'
                : 'No alerts match your current filter settings.',
            style: AppTheme.darkTheme.textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _showAlertDetails(Map<String, dynamic> alert) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: 70.h,
        decoration: BoxDecoration(
          color: AppTheme.darkTheme.colorScheme.surface,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(16),
          ),
        ),
        child: Column(
          children: [
            // Handle bar
            Container(
              width: 12.w,
              height: 0.5.h,
              margin: EdgeInsets.symmetric(vertical: 1.h),
              decoration: BoxDecoration(
                color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(4.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(3.w),
                          decoration: BoxDecoration(
                            color: alert['color'].withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: CustomIconWidget(
                            iconName: alert['icon'],
                            size: 32,
                            color: alert['color'],
                          ),
                        ),
                        SizedBox(width: 3.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                alert['title'],
                                style: AppTheme.darkTheme.textTheme.titleLarge,
                              ),
                              Text(
                                alert['source'],
                                style: AppTheme.darkTheme.textTheme.bodySmall
                                    ?.copyWith(
                                  color: AppTheme
                                      .darkTheme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 3.h),

                    // Details
                    Container(
                      padding: EdgeInsets.all(4.w),
                      decoration: BoxDecoration(
                        color: AppTheme.darkTheme.scaffoldBackgroundColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        alert['message'],
                        style: AppTheme.darkTheme.textTheme.bodyMedium,
                      ),
                    ),

                    SizedBox(height: 2.h),

                    // Metadata
                    Row(
                      children: [
                        CustomIconWidget(
                          iconName: 'access_time',
                          size: 16,
                          color:
                              AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                        ),
                        SizedBox(width: 2.w),
                        Text(
                          alert['timestamp'],
                          style: AppTheme.darkTheme.textTheme.bodySmall,
                        ),
                        SizedBox(width: 4.w),
                        CustomIconWidget(
                          iconName: 'location_on',
                          size: 16,
                          color:
                              AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                        ),
                        SizedBox(width: 2.w),
                        Expanded(
                          child: Text(
                            alert['location'],
                            style: AppTheme.darkTheme.textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 3.h),

                    // Actions
                    Text(
                      'Available Actions',
                      style: AppTheme.darkTheme.textTheme.titleMedium,
                    ),
                    SizedBox(height: 2.h),

                    ...(alert['actions'] as List).map((action) {
                      return Container(
                        width: double.infinity,
                        margin: EdgeInsets.only(bottom: 2.h),
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            _onAlertAction(alert['id'], action);
                          },
                          child: Text(action),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
