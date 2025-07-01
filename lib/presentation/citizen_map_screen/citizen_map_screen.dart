import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/area_stats_widget.dart';
import './widgets/filter_buttons_widget.dart';

import './widgets/map_header_widget.dart';
import './widgets/map_widget.dart';

// Main Screen Widget
class CitizenMapScreen extends StatefulWidget {
  const CitizenMapScreen({super.key});

  @override
  State<CitizenMapScreen> createState() => _CitizenMapScreenState();
}

class _CitizenMapScreenState extends State<CitizenMapScreen>
    with AutomaticKeepAliveClientMixin<CitizenMapScreen> {
    final Set<String> _activeFilters = {'fire', 'carjacking', 'missing person'};
  Map<String, dynamic>? _selectedIncident;
  bool _showAreaStats = true;

  // Mock incident data
  final List<Map<String, dynamic>> _incidents = [
    {
      'id': '1',
      'category': 'fire',
      'title': 'Building Fire',
      'description': 'Fire reported in a residential building.',
      'latitude': 23.7590,
      'longitude': 90.3895,
      'timestamp': '5m ago',
      'status': 'active',
      'severity': 'urgent',
      'isLive': true,
      'videoUrl': 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
    },
    {
      'id': '2',
      'category': 'carjacking',
      'title': 'Shots Fired During Carjacking',
      'description': 'Reports of shots fired during a carjacking attempt.',
      'latitude': 23.7614,
      'longitude': 90.4076,
      'timestamp': '10m ago',
      'status': 'active',
      'severity': 'high',
      'isLive': false,
      'videoUrl': null,
    },
    {
      'id': '3',
      'category': 'missing person',
      'title': 'Citizen Network Found Missing Person',
      'description': 'A missing person has been located by the community.',
      'latitude': 23.7514,
      'longitude': 90.3976,
      'timestamp': '2m ago',
      'status': 'recent',
      'severity': 'medium',
      'isLive': false,
      'videoUrl': null,
    },
  ];

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context); // Ensure the state is kept alive
    return Scaffold(
      backgroundColor: AppTheme.backgroundDark,
      body: SafeArea(
        child: Stack(
          children: [
            MapWidget(
              incidents: _getFilteredIncidents(),
              onMapTap: _onMapTap,
            ),
            Positioned(
              top: 16,
              left: 16,
              right: 16,
              child: MapHeaderWidget(
                onSearchTap: () {
                  showSearch(
                    context: context,
                    delegate: IncidentSearchDelegate(incidents: _incidents),
                  );
                },
                onProfileTap: () {
                  // TODO: Implement profile navigation logic
                  print('Profile icon tapped');
                },
              ),
            ),
            Positioned(
              top: 80,
              left: 16,
              right: 16,
              child: FilterButtonsWidget(
                activeFilters: _activeFilters,
                onFilterToggle: _toggleFilter,
              ),
            ),
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              bottom: _showAreaStats ? 0 : -30.h,
              left: 0,
              right: 0,
              child: AreaStatsWidget(
                totalIncidents: _incidents.length,
                activeIncidents: _incidents.where((i) => i['status'] == 'active').length,
                safetyScore: 7.2, // Mock data
                onDismiss: () => setState(() => _showAreaStats = false),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _getFilteredIncidents() {
    return _incidents
        .where((incident) => _activeFilters.contains(incident['category'] as String))
        .toList();
  }

  void _toggleFilter(String filter) {
    setState(() {
      if (_activeFilters.contains(filter)) {
        _activeFilters.remove(filter);
      } else {
        _activeFilters.add(filter);
      }
    });
  }

  void _onMapTap() {
    setState(() {
      if (_selectedIncident != null) {
        _selectedIncident = null;
      } else {
        _showAreaStats = !_showAreaStats;
      }
    });
  }
}

// Search Delegate for incidents
class IncidentSearchDelegate extends SearchDelegate<String> {
  final List<Map<String, dynamic>> incidents;

  IncidentSearchDelegate({required this.incidents});

  @override
  ThemeData appBarTheme(BuildContext context) {
    return Theme.of(context).copyWith(
      scaffoldBackgroundColor: AppTheme.backgroundDark,
      appBarTheme: AppBarTheme(
        backgroundColor: AppTheme.backgroundDark,
        elevation: 0,
        iconTheme: IconThemeData(color: AppTheme.textPrimaryColor),
        titleTextStyle: TextStyle(
          color: AppTheme.textPrimaryColor,
          fontSize: 16.sp,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: TextStyle(color: AppTheme.textSecondaryColor),
        border: InputBorder.none,
      ),
    );
  }

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, '');
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = incidents
        .where((incident) =>
            (incident['title'] as String).toLowerCase().contains(query.toLowerCase()) ||
            (incident['description'] as String).toLowerCase().contains(query.toLowerCase()))
        .toList();

    return Container(
      color: AppTheme.backgroundDark,
      child: ListView.builder(
        itemCount: results.length,
        itemBuilder: (context, index) {
          final incident = results[index];
          return ListTile(
            title: Text(incident['title'] as String,
                style: TextStyle(color: AppTheme.textPrimaryColor)),
            subtitle: Text(incident['description'] as String,
                style: TextStyle(color: AppTheme.textSecondaryColor)),
            onTap: () {
              close(context, incident['id'] as String);
            },
          );
        },
      ),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = incidents
        .where((incident) =>
            (incident['title'] as String).toLowerCase().startsWith(query.toLowerCase()))
        .toList();

    return Container(
      color: AppTheme.backgroundDark,
      child: ListView.builder(
        itemCount: suggestions.length,
        itemBuilder: (context, index) {
          final incident = suggestions[index];
          return ListTile(
            leading: Icon(Icons.history, color: AppTheme.textSecondaryColor),
            title: Text(incident['title'] as String,
                style: TextStyle(color: AppTheme.textPrimaryColor)),
            onTap: () {
              query = incident['title'] as String;
              showResults(context);
            },
          );
        },
      ),
    );
  }
}
