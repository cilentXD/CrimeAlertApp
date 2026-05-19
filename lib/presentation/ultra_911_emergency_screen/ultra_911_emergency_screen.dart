import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/app_export.dart';
import './widgets/countdown_timer_widget.dart';
import './widgets/emergency_call_button_widget.dart';
import './widgets/emergency_contacts_widget.dart';
import './widgets/incident_type_buttons_widget.dart';
import './widgets/location_display_widget.dart';
import './widgets/medical_info_card_widget.dart';

class Ultra911EmergencyScreen extends StatefulWidget {
  const Ultra911EmergencyScreen({super.key});

  @override
  State<Ultra911EmergencyScreen> createState() =>
      _Ultra911EmergencyScreenState();
}

class _Ultra911EmergencyScreenState extends State<Ultra911EmergencyScreen>
    with TickerProviderStateMixin {
  bool _isEmergencyActive = false;
  bool _isCountdownActive = false;
  bool _isSilentMode = false;
  bool _isLocationSharing = false;
  int _countdownSeconds = 10;
  late AnimationController _pulseController;
  late AnimationController _countdownController;
  String _currentLocation = "Detecting location...";
  String _locationAccuracy = "High";

  // Mock emergency contacts data
  final List<Map<String, dynamic>> _emergencyContacts = [
    {
      "id": 1,
      "name": "Rashida Begum",
      "relationship": "Mother",
      "phone": "+880 1712-345678",
      "avatar":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "isPrimary": true,
    },
    {
      "id": 2,
      "name": "Karim Ahmed",
      "relationship": "Father",
      "phone": "+880 1798-765432",
      "avatar":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "isPrimary": true,
    },
    {
      "id": 3,
      "name": "Fatima Khan",
      "relationship": "Sister",
      "phone": "+880 1634-987654",
      "avatar":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "isPrimary": false,
    },
    {
      "id": 4,
      "name": "Dr. Rahman",
      "relationship": "Family Doctor",
      "phone": "+880 1555-123456",
      "avatar":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "isPrimary": false,
    },
  ];

  // Mock medical information
  final Map<String, dynamic> _medicalInfo = {
    "bloodType": "B+",
    "allergies": ["Penicillin", "Shellfish"],
    "medications": ["Metformin 500mg", "Lisinopril 10mg"],
    "conditions": ["Type 2 Diabetes", "Hypertension"],
    "emergencyNotes": "Diabetic - check blood sugar if unconscious",
    "lastUpdated": "2024-01-15",
  };

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _getCurrentLocation();
    _maximizeScreenBrightness();
  }

  void _initializeAnimations() {
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _countdownController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    );
  }

  void _getCurrentLocation() {
    // Simulate location detection
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _currentLocation = "Dhanmondi 27, Dhaka 1209, Bangladesh";
          _locationAccuracy = "High (±3m)";
        });
      }
    });
  }

  void _maximizeScreenBrightness() {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.light,
      ),
    );
  }

  void _startEmergencyCall() {
    if (_isSilentMode) {
      _activateSilentAlarm();
    } else {
      _startCountdown();
    }
  }

  void _startCountdown() {
    setState(() {
      _isCountdownActive = true;
      _countdownSeconds = 10;
    });

    _countdownController.forward();

    // Countdown timer
    for (int i = 10; i > 0; i--) {
      Future.delayed(Duration(seconds: 10 - i), () {
        if (mounted && _isCountdownActive) {
          setState(() {
            _countdownSeconds = i - 1;
          });

          if (i == 1) {
            _executeEmergencyCall();
          }
        }
      });
    }
  }

  void _cancelCountdown() {
    setState(() {
      _isCountdownActive = false;
      _countdownSeconds = 10;
    });
    _countdownController.reset();
  }

  void _executeEmergencyCall() {
    setState(() {
      _isEmergencyActive = true;
      _isCountdownActive = false;
      _isLocationSharing = true;
    });

    _pulseController.repeat();
    _notifyEmergencyContacts();
    _shareLocationWithAuthorities();

    // Simulate emergency call
    _showEmergencyDialog();
  }

  void _activateSilentAlarm() {
    setState(() {
      _isEmergencyActive = true;
      _isLocationSharing = true;
    });

    // Vibrate for silent alarm
    HapticFeedback.heavyImpact();
    _notifyEmergencyContacts();
    _shareLocationWithAuthorities();
  }

  void _notifyEmergencyContacts() {
    // Simulate notifying emergency contacts
    for (var contact
        in _emergencyContacts.where((c) => c["isPrimary"] == true)) {
      // Send emergency notification
      debugPrint("Notifying ${contact["name"]} at ${contact["phone"]}");
    }
  }

  void _shareLocationWithAuthorities() {
    // Simulate sharing location with authorities
    debugPrint("Sharing location: $_currentLocation with emergency services");
  }

  void _showEmergencyDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.accentRed,
        title: Text(
          "Emergency Call Active",
          style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
            color: AppTheme.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: 'phone',
              color: AppTheme.textPrimary,
              size: 48,
            ),
            SizedBox(height: 2.h),
            Text(
              "Connecting to Emergency Services...",
              style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 2.h),
            Text(
              "Location shared with authorities",
              style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                color: AppTheme.textPrimary.withValues(alpha: 0.8),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: _endEmergency,
            child: Text(
              "End Emergency",
              style: TextStyle(color: AppTheme.textPrimary),
            ),
          ),
        ],
      ),
    );
  }

  void _endEmergency() {
    setState(() {
      _isEmergencyActive = false;
      _isLocationSharing = false;
    });

    _pulseController.stop();
    Navigator.of(context).pop();

    // Show follow-up dialog
    _showFollowUpDialog();
  }

  void _showFollowUpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.secondaryDark,
        title: Text(
          "Emergency Ended",
          style: AppTheme.darkTheme.textTheme.titleLarge,
        ),
        content: Text(
          "Would you like to generate an incident report?",
          style: AppTheme.darkTheme.textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text("Not Now"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.pushNamed(context, '/incident-reporting-screen');
            },
            child: Text("Generate Report"),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _countdownController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          _isEmergencyActive ? AppTheme.accentRed : AppTheme.primaryDark,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: AppTheme.textPrimary,
            size: 24,
          ),
        ),
        title: Text(
          "Ultra 911 Emergency",
          style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                _isSilentMode = !_isSilentMode;
              });
            },
            icon: CustomIconWidget(
              iconName: _isSilentMode ? 'volume_off' : 'volume_up',
              color:
                  _isSilentMode ? AppTheme.warningAmber : AppTheme.textPrimary,
              size: 24,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
          child: Column(
            children: [
              // Location Display
              LocationDisplayWidget(
                currentLocation: _currentLocation,
                accuracy: _locationAccuracy,
                isSharing: _isLocationSharing,
              ),

              SizedBox(height: 3.h),

              // Emergency Call Button or Countdown
              _isCountdownActive
                  ? CountdownTimerWidget(
                      seconds: _countdownSeconds,
                      onCancel: _cancelCountdown,
                      controller: _countdownController,
                    )
                  : EmergencyCallButtonWidget(
                      onPressed: _startEmergencyCall,
                      isActive: _isEmergencyActive,
                      pulseController: _pulseController,
                      isSilentMode: _isSilentMode,
                    ),

              SizedBox(height: 4.h),

              // Emergency Contacts
              EmergencyContactsWidget(
                contacts: _emergencyContacts,
                onContactTap: (contact) {
                  // Handle emergency contact call
                  debugPrint("Calling ${contact["name"]} at ${contact["phone"]}");
                },
              ),

              SizedBox(height: 3.h),

              // Incident Type Buttons
              IncidentTypeButtonsWidget(
                onIncidentSelected: (type) {
                  debugPrint("Selected incident type: $type");
                  _startEmergencyCall();
                },
              ),

              SizedBox(height: 3.h),

              // Medical Information Card
              MedicalInfoCardWidget(
                medicalInfo: _medicalInfo,
              ),

              SizedBox(height: 2.h),

              // Emergency Chat Button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    // Navigate to emergency chat
                    debugPrint("Opening emergency chat");
                  },
                  icon: CustomIconWidget(
                    iconName: 'chat',
                    color: AppTheme.textPrimary,
                    size: 20,
                  ),
                  label: Text(
                    "Emergency Chat",
                    style: AppTheme.darkTheme.textTheme.labelLarge,
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 2.h),
                    side: BorderSide(color: AppTheme.borderSubtle),
                  ),
                ),
              ),

              SizedBox(height: 4.h),
            ],
          ),
        ),
      ),
    );
  }
}
