import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'package:desh_crime/main.dart';
import 'package:desh_crime/presentation/citizen_news_screen/widgets/story_widget.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp());

    // Wait for all animations to complete
    await tester.pumpAndSettle();

    // Verify that the app is running
    expect(find.byType(MaterialApp), findsOneWidget);

    // Debug: Check what text widgets are present
    final textWidgets = tester.widgetList(find.byType(Text));
    print('App contains text widgets:');
    for (final widget in textWidgets) {
      if (widget is Text) {
        print('- "${widget.data}"');
      }
    }
  });

  testWidgets('Map widget is properly initialized',
      (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp());

    // Wait for the app to initialize
    await tester.pumpAndSettle();

    // Verify that the map widget is present
    expect(find.byType(GoogleMap), findsOneWidget);
  });

  testWidgets('Location permission request works', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp());

    // Wait for the app to initialize
    await tester.pumpAndSettle();

    // Verify that location permission dialog appears
    expect(find.text('Location Permission'), findsOneWidget);
  });

  testWidgets('Map markers are visible', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp());

    // Wait for the app to initialize
    await tester.pumpAndSettle();

    // Verify that markers are visible on the map
    expect(find.byKey(Key('map_marker')), findsWidgets);
  });

  // Test StoryWidget
  testWidgets('StoryWidget works without overflow',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: StoryWidget(
              story: {
                'avatar': 'https://via.placeholder.com/150',
                'user': 'টেস্ট স্টোরি',
                'isLive': false,
                'isViewed': false,
              },
              onTap: () {},
            ),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Verify StoryWidget is present
    expect(find.byType(StoryWidget), findsOneWidget);
    expect(find.text('টেস্ট স্টোরি'), findsOneWidget);

    print('StoryWidget test successful!');
  });
}
