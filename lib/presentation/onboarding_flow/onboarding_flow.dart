import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/onboarding_page_widget.dart';
import './widgets/page_indicator_widget.dart';

class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({super.key});

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _onboardingData = [
    {
      "id": 1,
      "title": "Real-Time Crime Alerts",
      "description":
          "Stay informed about incidents in your area with instant notifications and live map updates showing crime locations near you.",
      "imageUrl":
          "https://images.unsplash.com/photo-1551288049-bebda4e38f71?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8bWFwJTIwYWxlcnR8ZW58MHx8MHx8fDA%3D",
      "iconName": "location_on",
      "features": [
        "Live incident markers",
        "Location-based alerts",
        "Emergency notifications"
      ]
    },
    {
      "id": 2,
      "title": "Report Incidents Instantly",
      "description":
          "Quickly report crimes and emergencies with photo evidence and GPS location to help keep your community safe.",
      "imageUrl":
          "https://images.pexels.com/photos/4386321/pexels-photo-4386321.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "iconName": "camera_alt",
      "features": [
        "Photo & video upload",
        "GPS location tagging",
        "Quick action buttons"
      ]
    },
    {
      "id": 3,
      "title": "Family Safety & Alert Zones",
      "description":
          "Create safety zones for family members and receive alerts when they enter or leave designated areas for peace of mind.",
      "imageUrl":
          "https://images.pixabay.com/photo/2017/08/06/12/06/people-2591874_1280.jpg",
      "iconName": "family_restroom",
      "features": [
        "Family location tracking",
        "Custom alert zones",
        "Emergency contacts"
      ]
    }
  ];

  void _nextPage() {
    if (_currentPage < _onboardingData.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _getStarted();
    }
  }

  void _skipOnboarding() {
    Navigator.pushReplacementNamed(context, '/map-screen');
  }

  void _getStarted() {
    Navigator.pushReplacementNamed(context, '/map-screen');
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                itemCount: _onboardingData.length,
                itemBuilder: (context, index) {
                  final pageData = _onboardingData[index];
                  return OnboardingPageWidget(
                    title: pageData["title"] as String,
                    description: pageData["description"] as String,
                    imageUrl: pageData["imageUrl"] as String,
                    iconName: pageData["iconName"] as String,
                    features: (pageData["features"] as List).cast<String>(),
                  );
                },
              ),
            ),
            _buildBottomSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(width: 15.w),
          Text(
            'Desh Crime Alert',
            style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          TextButton(
            onPressed: _skipOnboarding,
            style: TextButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
            ),
            child: Text(
              'Skip',
              style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.infoBlue,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSection() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
      child: Column(
        children: [
          PageIndicatorWidget(
            currentPage: _currentPage,
            totalPages: _onboardingData.length,
          ),
          SizedBox(height: 4.h),
          _buildActionButton(),
          SizedBox(height: 2.h),
        ],
      ),
    );
  }

  Widget _buildActionButton() {
    final bool isLastPage = _currentPage == _onboardingData.length - 1;

    return SizedBox(
      width: double.infinity,
      height: 6.h,
      child: ElevatedButton(
        onPressed: _nextPage,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.accentRed,
          foregroundColor: AppTheme.textPrimary,
          elevation: 2.0,
          shadowColor: AppTheme.shadowDark,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              isLastPage ? 'Get Started' : 'Next',
              style: AppTheme.darkTheme.textTheme.titleMedium?.copyWith(
                color: AppTheme.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (!isLastPage) ...[
              SizedBox(width: 2.w),
              CustomIconWidget(
                iconName: 'arrow_forward',
                color: AppTheme.textPrimary,
                size: 20,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
