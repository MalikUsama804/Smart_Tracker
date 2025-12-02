import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatelessWidget {
  final double lat;
  final double lng;

  MapScreen({required this.lat, required this.lng});

  @override
  Widget build(BuildContext context) {
    final pos = LatLng(lat, lng);

    return Scaffold(
      appBar: AppBar(title: Text("Location on Map")),
      body: GoogleMap(
        initialCameraPosition:
        CameraPosition(target: pos, zoom: 16),
        markers: {
          Marker(markerId: MarkerId("m1"), position: pos),
        },
      ),
    );
  }
}
