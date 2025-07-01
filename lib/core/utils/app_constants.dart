import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConstants {
  // Load environment variables
  static final String googleApiKey = dotenv.env['GOOGLE_MAPS_API_KEY'] ?? '';
}
