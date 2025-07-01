import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class BottomControlPanelWidget extends StatelessWidget {
  final bool isRecording;
  final bool isAudioMuted;
  final bool isLocationSharing;
  final bool showChat;
  final VoidCallback onToggleRecording;
  final VoidCallback onToggleAudio;
  final VoidCallback onToggleLocationSharing;
  final VoidCallback onToggleChat;
  final VoidCallback onEmergencyMode;
  final VoidCallback onNavigateToMap;
  final Animation<double> recordingAnimation;

  const BottomControlPanelWidget({
    super.key,
    required this.isRecording,
    required this.isAudioMuted,
    required this.isLocationSharing,
    required this.showChat,
    required this.onToggleRecording,
    required this.onToggleAudio,
    required this.onToggleLocationSharing,
    required this.onToggleChat,
    required this.onEmergencyMode,
    required this.onNavigateToMap,
    required this.recordingAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 4.w,
        right: 4.w,
        top: 3.h,
        bottom: MediaQuery.of(context).padding.bottom + 2.h,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            AppTheme.primaryDark.withValues(alpha: 0.7),
            AppTheme.primaryDark.withValues(alpha: 0.9),
            AppTheme.primaryDark,
          ],
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Top Row Controls
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Location Sharing Toggle
              _buildControlButton(
                icon: isLocationSharing ? 'location_on' : 'location_off',
                label: 'Location',
                isActive: isLocationSharing,
                onTap: onToggleLocationSharing,
                activeColor: AppTheme.successGreen,
              ),

              // Audio Mute Toggle
              _buildControlButton(
                icon: isAudioMuted ? 'mic_off' : 'mic',
                label: 'Audio',
                isActive: !isAudioMuted,
                onTap: onToggleAudio,
                activeColor: AppTheme.infoBlue,
              ),

              // Chat Toggle
              _buildControlButton(
                icon: showChat ? 'chat' : 'chat_bubble_outline',
                label: 'Chat',
                isActive: showChat,
                onTap: onToggleChat,
                activeColor: AppTheme.infoBlue,
              ),

              // Map View
              _buildControlButton(
                icon: 'map',
                label: 'Map',
                isActive: false,
                onTap: onNavigateToMap,
                activeColor: AppTheme.infoBlue,
              ),
            ],
          ),

          SizedBox(height: 3.h),

          // Bottom Row - Main Controls
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Emergency Services Button
              GestureDetector(
                onTap: onEmergencyMode,
                child: Container(
                  width: 15.w,
                  height: 7.h,
                  decoration: BoxDecoration(
                    color: AppTheme.accentRed,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.accentRed.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomIconWidget(
                        iconName: 'emergency',
                        size: 24.sp,
                        color: AppTheme.textPrimary,
                      ),
                      SizedBox(height: 0.5.h),
                      Text(
                        'SOS',
                        style:
                            AppTheme.darkTheme.textTheme.labelSmall?.copyWith(
                          color: AppTheme.textPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Recording Button
              GestureDetector(
                onTap: onToggleRecording,
                child: AnimatedBuilder(
                  animation: recordingAnimation,
                  builder: (context, child) {
                    return Container(
                      width: 20.w,
                      height: 10.h,
                      decoration: BoxDecoration(
                        color: isRecording
                            ? AppTheme.accentRed.withValues(
                                alpha: 0.8 + (0.2 * recordingAnimation.value))
                            : AppTheme.secondaryDark,
                        borderRadius: BorderRadius.circular(35),
                        border: Border.all(
                          color: isRecording
                              ? AppTheme.accentRed
                              : AppTheme.borderSubtle,
                          width: 2,
                        ),
                        boxShadow: isRecording
                            ? [
                                BoxShadow(
                                  color:
                                      AppTheme.accentRed.withValues(alpha: 0.4),
                                  blurRadius: 12,
                                  offset: Offset(0, 2),
                                ),
                              ]
                            : null,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomIconWidget(
                            iconName:
                                isRecording ? 'stop' : 'fiber_manual_record',
                            size: 32.sp,
                            color: AppTheme.textPrimary,
                          ),
                          SizedBox(height: 0.5.h),
                          Text(
                            isRecording ? 'STOP' : 'REC',
                            style: AppTheme.darkTheme.textTheme.labelSmall
                                ?.copyWith(
                              color: AppTheme.textPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // Spacer for symmetry
              SizedBox(width: 15.w),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({
    required String icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
    required Color activeColor,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 15.w,
        height: 7.h,
        decoration: BoxDecoration(
          color: isActive
              ? activeColor.withValues(alpha: 0.2)
              : AppTheme.secondaryDark.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActive ? activeColor : AppTheme.borderSubtle,
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(
              iconName: icon,
              size: 20.sp,
              color: isActive ? activeColor : AppTheme.textSecondary,
            ),
            SizedBox(height: 0.5.h),
            Text(
              label,
              style: AppTheme.darkTheme.textTheme.labelSmall?.copyWith(
                color: isActive ? activeColor : AppTheme.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
