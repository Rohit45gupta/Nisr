import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> args = Get.arguments;
    final double latitude = args['latitude'] ?? 0.0;
    final double longitude = args['longitude'] ?? 0.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text("User Location"),
      ),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: LatLng(latitude, longitude),
          zoom: 14.0,
        ),
        markers: {
          Marker(
            markerId: MarkerId('user_location'),
            position: LatLng(latitude, longitude),
          ),
        },
      ),
    );
  }
}
