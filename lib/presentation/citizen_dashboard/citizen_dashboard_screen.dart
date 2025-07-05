import 'dart:ui';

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
      'icon': 'language',
      'label': 'News',
      'activeIcon': 'language',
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
      backgroundColor: const Color(0xFF1C1C1E), // Set a global dark background
      extendBody: true, // Ensures the body extends behind the navigation bar
      body: SafeArea(
        bottom: false, // Allow content to extend behind the navigation bar
        child: PageView(
          controller: _pageController,
          onPageChanged: _onPageChanged,
          children: _screens,
        ),
      ),
      bottomNavigationBar: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black
                  .withOpacity(0.5), // Reduced opacity for better transparency
              border: Border(
                top: BorderSide(
                  color: Colors.white.withOpacity(0.1),
                  width: 1,
                ),
              ),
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
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: isActive
                                ? BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        AppTheme.primary,
                                        Colors.blue.shade700,
                                      ],
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                    ),
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color:
                                            AppTheme.primary.withOpacity(0.3),
                                        spreadRadius: 1,
                                        blurRadius: 5,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  )
                                : const BoxDecoration(
                                    color: Colors.transparent,
                                    shape: BoxShape.circle,
                                  ),
                            child: CustomIconWidget(
                              iconName: item[isActive ? 'activeIcon' : 'icon'],
                              size: 26,
                              color: isActive
                                  ? Colors.white
                                  : AppTheme.textSecondaryColor,
                            ),
                          ),
                          // Conditionally build the Text widget to create the 'move up' effect
                          if (isActive)
                            Padding(
                              padding: const EdgeInsets.only(top: 5.0),
                              child: Text(
                                item['label'],
                                style: const TextStyle(
                                  color: AppTheme.primary,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
