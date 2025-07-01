import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/bottom_control_panel_widget.dart';
import './widgets/broadcast_header_widget.dart';
import './widgets/camera_controls_widget.dart';
import './widgets/chat_overlay_widget.dart';
import './widgets/emergency_mode_widget.dart';
import './widgets/pre_broadcast_setup_widget.dart';

class LiveIncidentBroadcastingScreen extends StatefulWidget {
  const LiveIncidentBroadcastingScreen({super.key});

  @override
  State<LiveIncidentBroadcastingScreen> createState() =>
      _LiveIncidentBroadcastingScreenState();
}

class _LiveIncidentBroadcastingScreenState
    extends State<LiveIncidentBroadcastingScreen>
    with TickerProviderStateMixin {
  bool _isBroadcasting = false;
  bool _isRecording = false;
  bool _isAudioMuted = false;
  bool _isFlashOn = false;
  bool _isFrontCamera = false;
  bool _isLocationSharing = true;
  bool _showChat = true;
  bool _isEmergencyMode = false;
  bool _showPreBroadcastSetup = true;
  int _viewerCount = 0;
  String _selectedIncidentType = 'General Emergency';
  String _privacySetting = 'Public';

  late AnimationController _pulseController;
  late AnimationController _recordingController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _recordingAnimation;

  final List<Map<String, dynamic>> _mockChatMessages = [
    {
      "id": 1,
      "username": "SafetyFirst",
      "message": "Stay safe! Authorities have been notified.",
      "timestamp": DateTime.now().subtract(Duration(minutes: 2)),
      "isEmergencyContact": true,
    },
    {
      "id": 2,
      "username": "CommunityWatch",
      "message": "We can see the location. Help is on the way!",
      "timestamp": DateTime.now().subtract(Duration(minutes: 1)),
      "isEmergencyContact": false,
    },
    {
      "id": 3,
      "username": "LocalResident",
      "message": "🚨 Emergency services contacted",
      "timestamp": DateTime.now().subtract(Duration(seconds: 30)),
      "isEmergencyContact": false,
    },
  ];

  final List<String> _incidentTypes = [
    'General Emergency',
    'Medical Emergency',
    'Fire Emergency',
    'Crime in Progress',
    'Natural Disaster',
    'Traffic Accident',
    'Missing Person',
    'Suspicious Activity'
  ];

  final List<String> _privacySettings = [
    'Public',
    'Followers Only',
    'Emergency Contacts Only'
  ];

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    _pulseController = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
    )..repeat(reverse: true);

    _recordingController = AnimationController(
      duration: Duration(milliseconds: 500),
      vsync: this,
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _recordingAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _recordingController, curve: Curves.easeInOut),
    );

    _simulateViewerCount();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _recordingController.dispose();
    SystemChrome.setPreferredOrientations(DeviceOrientation.values);
    super.dispose();
  }

  void _simulateViewerCount() {
    if (_isBroadcasting) {
      Future.delayed(Duration(seconds: 3), () {
        if (mounted && _isBroadcasting) {
          setState(() {
            _viewerCount += (1 + (DateTime.now().millisecond % 3));
          });
          _simulateViewerCount();
        }
      });
    }
  }

  void _startBroadcast() {
    setState(() {
      _isBroadcasting = true;
      _showPreBroadcastSetup = false;
      _viewerCount = 1;
    });
    _simulateViewerCount();

    // Show confirmation toast
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Live broadcast started'),
        backgroundColor: AppTheme.successGreen,
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _endBroadcast() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkTheme.colorScheme.surface,
        title: Text(
          'End Broadcast?',
          style: AppTheme.darkTheme.textTheme.titleLarge,
        ),
        content: Text(
          'Are you sure you want to end the live broadcast? This action cannot be undone.',
          style: AppTheme.darkTheme.textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _isBroadcasting = false;
                _isRecording = false;
                _viewerCount = 0;
              });
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.accentRed,
            ),
            child: Text('End Broadcast'),
          ),
        ],
      ),
    );
  }

  void _toggleRecording() {
    setState(() {
      _isRecording = !_isRecording;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isRecording ? 'Recording started' : 'Recording stopped'),
        backgroundColor:
            _isRecording ? AppTheme.accentRed : AppTheme.textSecondary,
        duration: Duration(seconds: 1),
      ),
    );
  }

  void _toggleAudio() {
    setState(() {
      _isAudioMuted = !_isAudioMuted;
    });
  }

  void _toggleFlash() {
    setState(() {
      _isFlashOn = !_isFlashOn;
    });
  }

  void _toggleCamera() {
    setState(() {
      _isFrontCamera = !_isFrontCamera;
    });
  }

  void _toggleLocationSharing() {
    setState(() {
      _isLocationSharing = !_isLocationSharing;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isLocationSharing
            ? 'Location sharing enabled'
            : 'Location sharing disabled'),
        backgroundColor:
            _isLocationSharing ? AppTheme.successGreen : AppTheme.warningAmber,
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _toggleChat() {
    setState(() {
      _showChat = !_showChat;
    });
  }

  void _activateEmergencyMode() {
    setState(() {
      _isEmergencyMode = true;
      _isLocationSharing = true;
    });

    showDialog(
      context: context,
      builder: (context) => EmergencyModeWidget(
        onContactAuthorities: () {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                  'Emergency services contacted! Broadcasting location...'),
              backgroundColor: AppTheme.accentRed,
              duration: Duration(seconds: 3),
            ),
          );
        },
      ),
    );
  }

  void _navigateToMap() {
    Navigator.pushNamed(context, '/map-screen');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryDark,
      body: Stack(
        children: [
          // Camera Preview Background
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppTheme.primaryDark.withValues(alpha: 0.3),
                  AppTheme.primaryDark.withValues(alpha: 0.7),
                  AppTheme.primaryDark,
                ],
              ),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomIconWidget(
                    iconName: 'videocam',
                    size: 80.sp,
                    color: AppTheme.textSecondary,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    'Camera Preview',
                    style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  Text(
                    'Live camera feed will appear here',
                    style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Pre-broadcast Setup Overlay
          if (_showPreBroadcastSetup && !_isBroadcasting)
            PreBroadcastSetupWidget(
              selectedIncidentType: _selectedIncidentType,
              privacySetting: _privacySetting,
              incidentTypes: _incidentTypes,
              privacySettings: _privacySettings,
              onIncidentTypeChanged: (value) {
                setState(() {
                  _selectedIncidentType = value;
                });
              },
              onPrivacySettingChanged: (value) {
                setState(() {
                  _privacySetting = value;
                });
              },
              onStartBroadcast: _startBroadcast,
              onCancel: () => Navigator.pop(context),
            ),

          // Broadcasting UI
          if (_isBroadcasting) ...[
            // Header
            BroadcastHeaderWidget(
              isLive: _isBroadcasting,
              viewerCount: _viewerCount,
              onEndBroadcast: _endBroadcast,
              pulseAnimation: _pulseAnimation,
            ),

            // Camera Controls
            Positioned(
              top: 15.h,
              right: 4.w,
              child: CameraControlsWidget(
                isFrontCamera: _isFrontCamera,
                isFlashOn: _isFlashOn,
                onToggleCamera: _toggleCamera,
                onToggleFlash: _toggleFlash,
              ),
            ),

            // Chat Overlay
            if (_showChat)
              Positioned(
                left: 4.w,
                top: 20.h,
                right: 4.w,
                child: ChatOverlayWidget(
                  messages: _mockChatMessages,
                  onHideChat: _toggleChat,
                ),
              ),

            // Bottom Control Panel
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: BottomControlPanelWidget(
                isRecording: _isRecording,
                isAudioMuted: _isAudioMuted,
                isLocationSharing: _isLocationSharing,
                showChat: _showChat,
                onToggleRecording: _toggleRecording,
                onToggleAudio: _toggleAudio,
                onToggleLocationSharing: _toggleLocationSharing,
                onToggleChat: _toggleChat,
                onEmergencyMode: _activateEmergencyMode,
                onNavigateToMap: _navigateToMap,
                recordingAnimation: _recordingAnimation,
              ),
            ),
          ],

          // Emergency Mode Indicator
          if (_isEmergencyMode)
            Positioned(
              top: 12.h,
              left: 4.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                decoration: BoxDecoration(
                  color: AppTheme.accentRed,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomIconWidget(
                      iconName: 'warning',
                      size: 16.sp,
                      color: AppTheme.textPrimary,
                    ),
                    SizedBox(width: 1.w),
                    Text(
                      'EMERGENCY MODE',
                      style: AppTheme.darkTheme.textTheme.labelSmall?.copyWith(
                        color: AppTheme.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
