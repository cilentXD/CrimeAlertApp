import 'package:flutter/material.dart';
import '../presentation/citizen_dashboard/citizen_dashboard_screen.dart';
import '../presentation/citizen_map_screen/citizen_map_screen.dart'
    as map_screen;
import '../presentation/incident_reporting_screen/incident_reporting_screen.dart';
import '../presentation/live_incident_broadcasting_screen/live_incident_broadcasting_screen.dart';
import '../presentation/news_feed_screen/news_feed_screen.dart';
import '../presentation/onboarding_flow/onboarding_flow.dart';
import '../presentation/auth/login_signup_page.dart';
import '../presentation/ultra_911_emergency_screen/ultra_911_emergency_screen.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String login = '/login';
  static const String onboardingFlow = '/onboarding-flow';
  static const String ultra911EmergencyScreen = '/ultra-911-emergency-screen';
  static const String mapScreen = '/map-screen';
  static const String liveIncidentBroadcastingScreen =
      '/live-incident-broadcasting-screen';
  static const String incidentReportingScreen = '/incident-reporting-screen';
  static const String newsFeedScreen = '/news-feed-screen';
  static const String citizenDashboard = '/citizen-dashboard';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const LoginSignUpPage(),
    login: (context) => const LoginSignUpPage(),
    onboardingFlow: (context) => const OnboardingFlow(),
    ultra911EmergencyScreen: (context) => const Ultra911EmergencyScreen(),
    mapScreen: (context) => const map_screen.CitizenMapScreen(),
    liveIncidentBroadcastingScreen: (context) =>
        const LiveIncidentBroadcastingScreen(),
    incidentReportingScreen: (context) => const IncidentReportingScreen(),
    newsFeedScreen: (context) => const NewsFeedScreen(),
    citizenDashboard: (context) => const CitizenDashboardScreen(),
    // TODO: Add your other routes here
  };
}
