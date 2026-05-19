import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../core/app_export.dart';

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
            (incident['title'] as String)
                .toLowerCase()
                .contains(query.toLowerCase()) ||
            (incident['description'] as String)
                .toLowerCase()
                .contains(query.toLowerCase()))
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
        .where((incident) => (incident['title'] as String)
            .toLowerCase()
            .startsWith(query.toLowerCase()))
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
