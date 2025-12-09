import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

// --- FUNGSI MAIN (Untuk Testing/Debug) ---
// Bagian ini memungkinkan kamu menjalankan file ini secara mandiri.
void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MapPicker(),
  ));
}

// --- WIDGET MAP PICKER ---
class MapPicker extends StatefulWidget {
  const MapPicker({super.key});

  @override
  State<MapPicker> createState() => _MapPickerState();
}

class _MapPickerState extends State<MapPicker> {
  // Controller untuk mengontrol kamera peta (opsional, tapi good practice)
  late GoogleMapController mapController;

  // Koordinat default (Surabaya)
  LatLng _selectedLatLng = const LatLng(-7.2575, 112.7521);

  // Set untuk menampung marker agar tidak duplikat
  final Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    // Panggil fungsi ini agar saat aplikasi dibuka, marker awal sudah muncul
    _updateMarker(_selectedLatLng);
  }

  // Fungsi yang dijalankan saat user menekan peta
  void _onMapTap(LatLng position) {
    setState(() {
      _selectedLatLng = position;
      _updateMarker(position);
    });
  }

  // Fungsi khusus untuk memperbarui posisi marker
  void _updateMarker(LatLng position) {
    _markers.clear(); // Hapus marker lama
    _markers.add(
      Marker(
        markerId: const MarkerId("selected_location"),
        position: position,
        infoWindow: InfoWindow(
          title: "Lokasi Terpilih",
          snippet: "Lat: ${position.latitude}, Lng: ${position.longitude}",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pilih Lokasi"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          // --- LAYER 1: GOOGLE MAP ---
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: _selectedLatLng,
              zoom: 13,
            ),
            markers: _markers,
            onTap: _onMapTap, // Menghubungkan ketukan jari ke fungsi
            onMapCreated: (controller) {
              mapController = controller;
            },
            myLocationButtonEnabled: true,
            myLocationEnabled: true, // Pastikan izin lokasi sudah diurus jika ingin fitur ini aktif
          ),

          // --- LAYER 2: INFORMASI KOORDINAT (CARD) ---
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Ikon Lokasi
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.location_on, color: Colors.blue, size: 28),
                  ),
                  const SizedBox(width: 15),
                  // Teks Koordinat
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          "Koordinat Saat Ini:",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          // Menggunakan toStringAsFixed(5) agar angka rapi
                          "${_selectedLatLng.latitude.toStringAsFixed(5)}, "
                          "${_selectedLatLng.longitude.toStringAsFixed(5)}",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ],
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