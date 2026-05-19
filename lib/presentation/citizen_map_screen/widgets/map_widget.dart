import 'dart:async';
import 'package:desh_crime/core/utils/app_constants.dart';
import 'package:desh_crime/presentation/citizen_map_screen/widgets/live_video_dialog.dart';
import 'package:desh_crime/theme/app_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class MapWidget extends StatefulWidget {
  final List<Map<String, dynamic>> incidents;
  final VoidCallback onMapTap;

  const MapWidget({
    super.key,
    required this.incidents,
    required this.onMapTap,
  });

  @override
  State<MapWidget> createState() => _MapWidgetState();
}

class _MapWidgetState extends State<MapWidget> {
  GoogleMapController? _mapController;
  Set<Marker> _markers = {};
  Set<Polyline> _polylines = {};
  Position? _currentPosition;

  static const CameraPosition _kInitialPosition = CameraPosition(
    target: LatLng(23.8103, 90.4125), // Centered on Dhaka
    zoom: 14.0,
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _getCurrentLocation();
      }
    });
  }

  @override
  void didUpdateWidget(covariant MapWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!listEquals(widget.incidents, oldWidget.incidents)) {
      _updateMarkers();
    }
  }

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }

  Future<void> _onMapCreated(GoogleMapController controller) async {
    _mapController = controller;
    if (_currentPosition != null) {
      _mapController!.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target:
                LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
            zoom: 16.0,
          ),
        ),
      );
    }
  }

  void _onMapTapped() {
    if (mounted) {
      setState(() {
        _polylines.clear();
      });
    }
    widget.onMapTap();
  }

  Future<bool> _handleLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content:
                Text('Location services are disabled. Please enable them.')));
      }
      return false;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
              content: Text('Location permissions are denied.')));
        }
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Location permissions are permanently denied.')));
      }
      return false;
    }

    return true;
  }

  Future<void> _getCurrentLocation() async {
    final hasPermission = await _handleLocationPermission();
    if (!hasPermission) return;

    try {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      if (mounted) {
        setState(() {
          _currentPosition = position;
        });

        _updateMarkers();

        _mapController?.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(
              target: LatLng(position.latitude, position.longitude),
              zoom: 16.0,
            ),
          ),
        );
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error getting current location: $e');
      }
    }
  }

  Future<BitmapDescriptor> _getIconForType(String type) async {
    String iconPath;
    final lowerType = type.trim().toLowerCase();

    switch (lowerType) {
      case 'live':
        iconPath = 'assets/icons/live.png';
        break;
      case 'fire':
        iconPath = 'assets/icons/fire.png';
        break;
      case 'shooting':
      case 'gun':
        iconPath = 'assets/icons/gun.png';
        break;
      case 'carjacking':
      case 'theft':
      case 'robbery':
        iconPath = 'assets/icons/car.png';
        break;
      case 'person':
      case 'assault':
      case 'kidnapping':
        iconPath = 'assets/icons/person.png';
        break;
      default:
        return BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure);
    }

    try {
      return await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(size: Size(48, 48)),
        iconPath,
      );
    } catch (e) {
      if (kDebugMode) {
        debugPrint(
            'Error loading marker icon for type "$type" from path "$iconPath": $e');
      }
      return BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed);
    }
  }

  void _updateMarkers() {
    if (!mounted) return;

    _buildMarkers().then((newMarkers) {
      if (mounted) {
        setState(() {
          _markers = newMarkers;
        });
      }
    });
  }

  Future<Set<Marker>> _buildMarkers() async {
    final Set<Marker> newMarkers = {};

    // --- ডিবাগিং কোড শুরু ---
    // মার্কার রেন্ডারিং পরীক্ষা করার জন্য একটি হার্ডকোডেড মার্কার যোগ করা হলো
    newMarkers.add(
      const Marker(
        markerId: MarkerId('test_marker'),
        position: LatLng(23.8103, 90.4125), // Dhaka's coordinates
        icon: BitmapDescriptor.defaultMarker,
        infoWindow: InfoWindow(title: 'Test Marker'),
      ),
    );
    // --- ডিবাগিং কোড শেষ ---

    for (var incident in widget.incidents) {
      final lat = incident['latitude'] as double?;
      final lng = incident['longitude'] as double?;
      final type = incident['category'] as String? ?? 'unknown';

      if (lat != null && lng != null) {
        final markerId = MarkerId(incident['id'].toString());
        final position = LatLng(lat, lng);
        final icon = await _getIconForType(type);

        final marker = Marker(
          markerId: markerId,
          position: position,
          icon: icon,
          infoWindow: InfoWindow(
            title: incident['title'] as String?,
            snippet: incident['description'] as String?,
          ),
          onTap: () => _onMarkerTapped(incident),
        );
        newMarkers.add(marker);
      }
    }

    if (_currentPosition != null) {
      newMarkers.add(
        Marker(
          markerId: const MarkerId('currentLocation'),
          position:
              LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
          icon:
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
          infoWindow: const InfoWindow(title: 'Your Location'),
        ),
      );
    }

    return newMarkers;
  }

  Future<void> _getDirections(LatLng destination) async {
    if (_currentPosition == null || AppConstants.googleApiKey.isEmpty) {
      if (kDebugMode) {
        debugPrint('Cannot get directions: Current position or API key is missing.');
      }
      return;
    }

    PolylinePoints polylinePoints = PolylinePoints();
    PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
      googleApiKey: AppConstants.googleApiKey,
      request: PolylineRequest(
        origin: PointLatLng(
            _currentPosition!.latitude, _currentPosition!.longitude),
        destination: PointLatLng(destination.latitude, destination.longitude),
        mode: TravelMode.driving,
      ),
    );

    if (kDebugMode) {
      debugPrint('Directions API Status: ${result.status}');
      if (result.errorMessage != null && result.errorMessage!.isNotEmpty) {
        debugPrint('Directions API Error: ${result.errorMessage}');
      }
      debugPrint('Number of points: ${result.points.length}');
    }

    if (result.points.isNotEmpty) {
      List<LatLng> polylineCoordinates = [];
      for (var point in result.points) {
        polylineCoordinates.add(LatLng(point.latitude, point.longitude));
      }

      Polyline polyline = Polyline(
        polylineId: const PolylineId('route'),
        color: AppTheme.primary, // Corrected theme color
        points: polylineCoordinates,
        width: 5,
      );

      if (mounted) {
        setState(() {
          _polylines = {polyline};
        });
      }
    } else {
      if (kDebugMode) {
        debugPrint('Directions API Error: ${result.errorMessage}');
      }
    }
  }

  void _onMarkerTapped(Map<String, dynamic> incident) async {
    if (incident['isLive'] == true && incident['videoUrl'] != null) {
      showDialog(
        context: context,
        builder: (context) => LiveVideoDialog(videoUrl: incident['videoUrl']!),
      );
    } else {
      final lat = incident['latitude'] as double?;
      final lng = incident['longitude'] as double?;

      if (lat != null && lng != null) {
        _getDirections(LatLng(lat, lng));
      }
    }
  }

  Widget _buildMapButton(IconData icon, Color color, VoidCallback onPressed) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: 4.0,
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: Container(
          width: 12.w,
          height: 12.w,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 7.w),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GoogleMap(
          onMapCreated: _onMapCreated,
          initialCameraPosition: _kInitialPosition,
          markers: _markers,
          polylines: _polylines,
          myLocationEnabled: false,
          myLocationButtonEnabled: false,
          zoomGesturesEnabled: true,
          zoomControlsEnabled: false,
          onTap: (LatLng position) {
            _onMapTapped();
          },
          gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
            Factory<EagerGestureRecognizer>(() => EagerGestureRecognizer()),
          },
        ),
        Positioned(
          bottom: 30.h,
          right: 16,
          child: Column(
            children: [
              _buildMapButton(Icons.favorite_border, Colors.pink, () {}),
              const SizedBox(height: 12),
              _buildMapButton(Icons.home_outlined, Colors.blue, () {}),
              const SizedBox(height: 12),
              _buildMapButton(
                  Icons.person_add_alt_1_outlined, Colors.green, () {}),
            ],
          ),
        ),
        Positioned(
          right: 4.w,
          bottom: 35.w,
          child: Column(
            children: [
              _buildMapButton(
                Icons.my_location,
                Colors.green,
                _getCurrentLocation,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
