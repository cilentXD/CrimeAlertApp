import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import './widgets/emergency_contacts_widget.dart';
import './widgets/safety_header_widget.dart';
import './widgets/safety_tip_widget.dart';
import './widgets/safety_tools_widget.dart';

class CitizenSafetyScreen extends StatefulWidget {
  const CitizenSafetyScreen({super.key});

  @override
  State<CitizenSafetyScreen> createState() => _CitizenSafetyScreenState();
}

class _CitizenSafetyScreenState extends State<CitizenSafetyScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _safetyTips = [
    {
      "id": "tip_1",
      "category": "Personal Safety",
      "title": "Walking Alone at Night",
      "description":
          "Stay in well-lit areas, avoid shortcuts through dark alleys, and keep your phone charged.",
      "importance": "high",
      "image":
          "https://images.pexels.com/photos/1029599/pexels-photo-1029599.jpeg?auto=compress&cs=tinysrgb&w=800",
      "steps": [
        "Stick to main roads and well-lit paths",
        "Walk confidently and stay alert",
        "Keep your phone accessible but don't be distracted",
        "Trust your instincts if something feels wrong"
      ]
    },
    {
      "id": "tip_2",
      "category": "Digital Safety",
      "title": "Avoiding Online Scams",
      "description":
          "Protect yourself from phishing attempts and fraudulent online activities.",
      "importance": "high",
      "image":
          "https://images.pexels.com/photos/5380664/pexels-photo-5380664.jpeg?auto=compress&cs=tinysrgb&w=800",
      "steps": [
        "Never share personal information via email or text",
        "Verify suspicious messages directly with institutions",
        "Use strong, unique passwords for all accounts",
        "Enable two-factor authentication when available"
      ]
    },
    {
      "id": "tip_3",
      "category": "Home Security",
      "title": "Securing Your Home",
      "description":
          "Essential tips to keep your home and family safe from break-ins.",
      "importance": "medium",
      "image":
          "https://images.pexels.com/photos/1029599/pexels-photo-1029599.jpeg?auto=compress&cs=tinysrgb&w=800",
      "steps": [
        "Install good quality locks on all doors and windows",
        "Use timer lights when away from home",
        "Don't advertise expensive purchases or vacations online",
        "Get to know your neighbors for community watch"
      ]
    },
  ];

  final List<Map<String, dynamic>> _emergencyContacts = [
    {
      "name": "National Emergency",
      "number": "999",
      "description": "Police, Fire, Medical emergencies",
      "icon": "emergency",
      "color": Colors.red
    },
    {
      "name": "Police Control Room",
      "number": "100",
      "description": "Direct police assistance",
      "icon": "local_police",
      "color": Colors.blue
    },
    {
      "name": "Fire Service",
      "number": "101",
      "description": "Fire emergencies",
      "icon": "local_fire_department",
      "color": Colors.orange
    },
    {
      "name": "Medical Emergency",
      "number": "102",
      "description": "Ambulance services",
      "icon": "local_hospital",
      "color": Colors.green
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            SafetyHeaderWidget(),

            // Tab Bar
            Container(
              decoration: BoxDecoration(
                color: AppTheme.darkTheme.colorScheme.surface,
                border: Border(
                  bottom: BorderSide(
                    color: AppTheme.darkTheme.dividerColor,
                    width: 0.5,
                  ),
                ),
              ),
              child: TabBar(
                controller: _tabController,
                tabs: [
                  Tab(text: 'Safety Tips'),
                  Tab(text: 'Emergency'),
                  Tab(text: 'Tools'),
                ],
                labelColor: AppTheme.darkTheme.colorScheme.primary,
                unselectedLabelColor:
                    AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                indicatorColor: AppTheme.darkTheme.colorScheme.primary,
              ),
            ),

            // Tab Views
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  // Safety Tips Tab
                  ListView.builder(
                    padding: EdgeInsets.all(4.w),
                    itemCount: _safetyTips.length,
                    itemBuilder: (context, index) {
                      final tip = _safetyTips[index];
                      return SafetyTipWidget(
                        tip: tip,
                        onTap: () {
                          _showTipDetails(tip);
                        },
                      );
                    },
                  ),

                  // Emergency Contacts Tab
                  EmergencyContactsWidget(
                    contacts: _emergencyContacts,
                  ),

                  // Safety Tools Tab
                  SafetyToolsWidget(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showTipDetails(Map<String, dynamic> tip) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: 80.h,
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
              margin: EdgeInsets.symmetric(vertical: 1.h),
              decoration: BoxDecoration(
                color: AppTheme.darkTheme.colorScheme.onSurfaceVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image
                  Container(
                    height: 20.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: NetworkImage(tip['image']),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  SizedBox(height: 2.h),

                  // Category
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                    decoration: BoxDecoration(
                      color: AppTheme.darkTheme.colorScheme.primary
                          .withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      tip['category'],
                      style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.darkTheme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  SizedBox(height: 2.h),

                  // Title
                  Text(
                    tip['title'],
                    style: AppTheme.darkTheme.textTheme.headlineSmall,
                  ),
                  SizedBox(height: 1.h),

                  // Description
                  Text(
                    tip['description'],
                    style: AppTheme.darkTheme.textTheme.bodyMedium,
                  ),
                  SizedBox(height: 3.h),

                  // Steps
                  Text(
                    'Safety Steps:',
                    style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 2.h),

                  ...((tip['steps'] as List).asMap().entries.map((entry) {
                    final index = entry.key;
                    final step = entry.value;
                    return Padding(
                      padding: EdgeInsets.only(bottom: 1.5.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 6.w,
                            height: 6.w,
                            decoration: BoxDecoration(
                              color: AppTheme.darkTheme.colorScheme.primary,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                '${index + 1}',
                                style: AppTheme.darkTheme.textTheme.bodySmall
                                    ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 3.w),
                          Expanded(
                            child: Text(
                              step,
                              style: AppTheme.darkTheme.textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
