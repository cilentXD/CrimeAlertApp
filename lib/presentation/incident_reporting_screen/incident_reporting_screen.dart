import 'dart:io';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/app_export.dart';
import './widgets/datetime_picker_widget.dart';
import './widgets/emergency_priority_widget.dart';
import './widgets/incident_description_widget.dart';
import './widgets/incident_type_selector_widget.dart';
import './widgets/location_confirmation_widget.dart';
import './widgets/location_details_widget.dart';
import './widgets/media_capture_widget.dart';
import './widgets/privacy_settings_widget.dart';

class IncidentReportingScreen extends StatefulWidget {
  const IncidentReportingScreen({super.key});

  @override
  State<IncidentReportingScreen> createState() =>
      _IncidentReportingScreenState();
}

class _IncidentReportingScreenState extends State<IncidentReportingScreen> {
  Position? currentLocation;
  String selectedIncidentType = 'Robbery';
  String incidentDescription = '';
  List<XFile> uploadedImages = [];
  DateTime selectedDateTime = DateTime.now();
  bool isAnonymous = false;
  double emergencyPriority = 3.0;
  bool showLocationDetails = false;
  bool isSubmitting = false;
  final TextEditingController _locationDetailsController =
      TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  List<String> capturedMedia = [];

  final List<Map<String, dynamic>> incidentTypes = [
    {'type': 'Robbery', 'icon': 'security', 'color': Colors.red},
    {'type': 'Theft', 'icon': 'theft', 'color': Colors.orange},
    {'type': 'Assault', 'icon': 'warning', 'color': Colors.purple},
    {'type': 'Accident', 'icon': 'accident', 'color': Colors.blue},
    {'type': 'Fire', 'icon': 'fire', 'color': Colors.amber},
    {'type': 'Other', 'icon': 'more_horiz', 'color': Colors.grey},
  ];

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  @override
  void dispose() {
    _locationDetailsController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _getCurrentLocation() async {
    try {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      setState(() {
        currentLocation = position;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error getting location: $e')),
        );
      }
    }
  }

  bool _isFormValid() {
    return currentLocation != null &&
        selectedIncidentType != null &&
        incidentDescription.isNotEmpty;
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Success'),
        content: const Text('Incident reported successfully!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  Future<void> _submitIncident() async {
    if (!_isFormValid()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all required fields')),
      );
      return;
    }
    setState(() => isSubmitting = true);

    try {
      // Upload images
      final storage = FirebaseStorage.instance;
      final List<String> imageUrls = [];
      for (final image in uploadedImages) {
        final ref = storage.ref().child(
            'incidents/${DateTime.now().millisecondsSinceEpoch}_${image.path.split('/').last}');
        await ref.putFile(File(image.path));
        final url = await ref.getDownloadURL();
        imageUrls.add(url);
      }

      // Save report to Firestore
      final db = FirebaseFirestore.instance;
      await db.collection('incidents').add({
        'location': {
          'latitude': currentLocation?.latitude,
          'longitude': currentLocation?.longitude,
        },
        'type': selectedIncidentType,
        'description': incidentDescription,
        'images': imageUrls,
        'timestamp': selectedDateTime.toIso8601String(),
        'status': 'reported',
        'isAnonymous': isAnonymous,
        'priority': emergencyPriority,
        'locationDetails': _locationDetailsController.text,
        'capturedMedia': capturedMedia,
      });

      if (mounted) {
        _showSuccessDialog();
        Navigator.of(context).pop();
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error reporting incident: $e')),
      );
    } finally {
      if (mounted) setState(() => isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Report Incident'),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Location Confirmation
            LocationConfirmationWidget(
              locationData: currentLocation != null
                  ? {
                      'latitude': currentLocation!.latitude,
                      'longitude': currentLocation!.longitude,
                      'address': 'Your current location'
                    }
                  : {},
            ),

            const SizedBox(height: 24),

            // Incident Type Selector
            IncidentTypeSelectorWidget(
              incidentTypes: incidentTypes,
              selectedType: selectedIncidentType,
              onTypeSelected: (type) {
                setState(() {
                  selectedIncidentType = type;
                });
              },
            ),

            const SizedBox(height: 24),

            // Description Input
            IncidentDescriptionWidget(
              controller: _descriptionController,
              onChanged: (val) {
                setState(() {
                  incidentDescription = val;
                });
              },
            ),

            const SizedBox(height: 24),

            // Image Upload
            MediaCaptureWidget(
              capturedMedia: capturedMedia,
              onMediaCaptured: (mediaPath) {
                setState(() {
                  capturedMedia.add(mediaPath);
                });
              },
              onMediaRemoved: (index) {
                setState(() {
                  capturedMedia.removeAt(index);
                });
              },
            ),

            const SizedBox(height: 24),

            // Date & Time Picker
            DateTimePickerWidget(
              selectedDateTime: selectedDateTime,
              onDateTimeChanged: (dateTime) {
                setState(() {
                  selectedDateTime = dateTime;
                });
              },
            ),

            const SizedBox(height: 24),

            // Privacy Settings
            PrivacySettingsWidget(
              isAnonymous: isAnonymous,
              onAnonymousChanged: (value) {
                setState(() {
                  isAnonymous = value;
                });
              },
            ),

            const SizedBox(height: 24),

            // Emergency Priority
            EmergencyPriorityWidget(
              priority: emergencyPriority,
              onPriorityChanged: (value) {
                setState(() {
                  emergencyPriority = value;
                });
              },
            ),

            const SizedBox(height: 24),

            // Location Details
            LocationDetailsWidget(
              controller: _locationDetailsController,
              isExpanded: showLocationDetails,
              onExpandChanged: (expanded) {
                setState(() {
                  showLocationDetails = expanded;
                });
              },
            ),

            const SizedBox(height: 32),

            ElevatedButton(
              onPressed: isSubmitting ? null : _submitIncident,
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: isSubmitting
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text(
                      'Submit Report',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
