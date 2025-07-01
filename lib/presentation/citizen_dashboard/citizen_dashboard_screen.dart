import 'package:flutter/material.dart';
import '../citizen_news_screen/citizen_news_screen.dart';
import '../citizen_map_screen/citizen_map_screen.dart';
import '../citizen_alert_community_screen/citizen_alert_community_screen.dart';
import '../citizen_safety_screen/citizen_safety_screen.dart';
import '../citizen_alerts_screen/citizen_alerts_screen.dart';
import '../../core/app_export.dart';

class CitizenDashboardScreen extends StatefulWidget {
  const CitizenDashboardScreen({super.key});

  @override
  State<CitizenDashboardScreen> createState() => _CitizenDashboardScreenState();
}

class _CitizenDashboardScreenState extends State<CitizenDashboardScreen> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  final List<Widget> _screens = [
    const CitizenNewsScreen(),
    const CitizenMapScreen(),
    const CitizenAlertCommunityScreen(),
    const CitizenSafetyScreen(),
    const CitizenAlertsScreen(),
  ];

  final List<Map<String, dynamic>> _navigationItems = [
    {
      'icon': 'article',
      'label': 'News',
      'activeIcon': 'article',
    },
    {
      'icon': 'map',
      'label': 'Map',
      'activeIcon': 'map',
    },
    {
      'icon': 'groups',
      'label': 'Community',
      'activeIcon': 'groups',
    },
    {
      'icon': 'security',
      'label': 'Safety',
      'activeIcon': 'security',
    },
    {
      'icon': 'notifications_active',
      'label': 'Alerts',
      'activeIcon': 'notifications_active',
    },
  ];

  void _onNavigationTap(int index) {
    setState(() {
      _currentIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: _onPageChanged,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppTheme.backgroundDark,
          boxShadow: [
            BoxShadow(
              color: Colors.white.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Container(
            height: 80,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: _navigationItems.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                final isActive = _currentIndex == index;

                return GestureDetector(
                  onTap: () => _onNavigationTap(index),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isActive
                          ? AppTheme.primary.withOpacity(0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CustomIconWidget(
                          iconName: item[isActive ? 'activeIcon' : 'icon'],
                          size: 24,
                          color: isActive ? AppTheme.primary : AppTheme.textSecondaryColor,
                        ),
                        const SizedBox(height: 5),
                        Text(
                          item['label'],
                          style: TextStyle(
                            color: isActive ? AppTheme.primary : AppTheme.textSecondaryColor,
                            fontSize: 12,
                            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}