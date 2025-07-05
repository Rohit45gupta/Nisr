import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatelessWidget {
  final LatLng userLocation = const LatLng(37.7749, -122.4194);

  const MapScreen({super.key}); // Example coordinates

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Location')),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: userLocation,
          zoom: 14.0,
        ),
        markers: {
          Marker(
            markerId: const MarkerId('userLocation'),
            position: userLocation,
          ),
        },
      ),
    );
  }
}
