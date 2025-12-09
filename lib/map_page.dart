import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';


class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage>{

  static const LatLng _kMapCenter =  LatLng(-7.3112593, 112.7284937);
  static final CameraPosition kInitialPosition = CameraPosition(
    target: _kMapCenter,
    zoom: 13.0
  ); 

  final Set<Marker> _markers = {
    Marker(
      markerId: const MarkerId("Surabaya"),
      // Koordinat Surabaya (Pusat Kota)
      position: const LatLng(-7.2575, 112.7521), 
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      infoWindow: const InfoWindow(title: "Surabaya")
    ),
    Marker(
      markerId: const MarkerId("Pasuruan"),
      // Koordinat Pasuruan (Pusat Kota)
      position: const LatLng(-7.6453, 112.9075), 
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      infoWindow: const InfoWindow(title: "Pasuruan")
    ),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('demo google maps'),),
      body: GoogleMap(
        initialCameraPosition: kInitialPosition,
        markers: _markers,
      ),
    );
  }
}