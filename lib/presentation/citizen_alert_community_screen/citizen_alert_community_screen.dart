import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import './widgets/alert_post_widget.dart';
import './widgets/community_header_widget.dart';
import './widgets/create_alert_widget.dart';

class CitizenAlertCommunityScreen extends StatefulWidget {
  const CitizenAlertCommunityScreen({super.key});

  @override
  State<CitizenAlertCommunityScreen> createState() =>
      _CitizenAlertCommunityScreenState();
}

class _CitizenAlertCommunityScreenState
    extends State<CitizenAlertCommunityScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _showCreateAlert = false;

  final List<Map<String, dynamic>> _alerts = [
    {
      "id": "alert_1",
      "user": {
        "name": "Sarah Khan",
        "avatar":
            "https://images.pexels.com/photos/3763188/pexels-photo-3763188.jpeg?auto=compress&cs=tinysrgb&w=150",
        "location": "Gulshan 2"
      },
      "type": "suspicious_activity",
      "title": "Suspicious Person Near ATM",
      "description":
          "Saw someone loitering around Standard Bank ATM for over 30 minutes. Seemed to be watching people enter PINs.",
      "location": "Gulshan 2 Circle, Standard Bank ATM",
      "timestamp": "15 mins ago",
      "priority": "high",
      "status": "active",
      "interactions": {"confirms": 8, "comments": 12, "shares": 3},
      "media":
          "https://images.pexels.com/photos/5380664/pexels-photo-5380664.jpeg?auto=compress&cs=tinysrgb&w=800"
    },
    {
      "id": "alert_2",
      "user": {
        "name": "Ahmed Rahman",
        "avatar":
            "https://images.pexels.com/photos/614810/pexels-photo-614810.jpeg?auto=compress&cs=tinysrgb&w=150",
        "location": "Dhanmondi"
      },
      "type": "safety_concern",
      "title": "Broken Street Light - Dark Area",
      "description":
          "Multiple street lights are out on Road 15A. Very dark at night, making it unsafe for pedestrians.",
      "location": "Dhanmondi 15A, near Rabindra Sarobar",
      "timestamp": "2 hours ago",
      "priority": "medium",
      "status": "reported",
      "interactions": {"confirms": 15, "comments": 8, "shares": 5},
      "media":
          "https://images.pexels.com/photos/1029599/pexels-photo-1029599.jpeg?auto=compress&cs=tinysrgb&w=800"
    },
    {
      "id": "alert_3",
      "user": {
        "name": "Community Watch Banani",
        "avatar":
            "https://images.pexels.com/photos/8728380/pexels-photo-8728380.jpeg?auto=compress&cs=tinysrgb&w=150",
        "location": "Banani",
        "isVerified": true
      },
      "type": "emergency",
      "title": "Vehicle Breakdown - Road Blocked",
      "description":
          "Large truck broke down blocking main road. Traffic backing up. Emergency services called.",
      "location": "Banani-Gulshan Link Road",
      "timestamp": "5 mins ago",
      "priority": "critical",
      "status": "emergency",
      "interactions": {"confirms": 23, "comments": 34, "shares": 12},
      "media":
          "https://images.pexels.com/photos/2882234/pexels-photo-2882234.jpeg?auto=compress&cs=tinysrgb&w=800"
    },
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _toggleCreateAlert() {
    setState(() {
      _showCreateAlert = !_showCreateAlert;
    });
  }

  void _onAlertInteraction(String alertId, String action) {
    // Handle alert interactions
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$action alert $alertId'),
        backgroundColor: AppTheme.darkTheme.colorScheme.secondary,
      ),
    );
  }

  Future<void> _refreshAlerts() async {
    await Future.delayed(const Duration(seconds: 2));
    // Refresh logic here
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // Header
                CommunityHeaderWidget(
                  onCreateAlert: _toggleCreateAlert,
                ),

                // Alerts List
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: _refreshAlerts,
                    color: AppTheme.darkTheme.colorScheme.primary,
                    backgroundColor: AppTheme.darkTheme.colorScheme.surface,
                    child: ListView.builder(
                      controller: _scrollController,
                      padding: EdgeInsets.symmetric(vertical: 1.h),
                      itemCount: _alerts.length,
                      itemBuilder: (context, index) {
                        final alert = _alerts[index];
                        return AlertPostWidget(
                          alert: alert,
                          onConfirm: () =>
                              _onAlertInteraction(alert['id'], 'Confirmed'),
                          onComment: () =>
                              _onAlertInteraction(alert['id'], 'Commented on'),
                          onShare: () =>
                              _onAlertInteraction(alert['id'], 'Shared'),
                          onProfile: () => _onAlertInteraction(
                              alert['id'], 'Viewed profile for'),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),

            // Create Alert Overlay
            if (_showCreateAlert)
              CreateAlertWidget(
                onClose: _toggleCreateAlert,
                onSubmit: (alertData) {
                  _toggleCreateAlert();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Alert submitted for review'),
                      backgroundColor: AppTheme.darkTheme.colorScheme.primary,
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
