// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class MapScreen extends StatefulWidget {
  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController _controller;
  LatLng _center = LatLng(37.42796133580664, -122.085749655962); // Default location
  String _searchQuery = '';
  List<Marker> _markers = [];

  void _onMapCreated(GoogleMapController controller) {
    _controller = controller;
  }

  Future<void> _searchPlace() async {
 if (_searchQuery.isEmpty) return;

 final response = await http.get(Uri.parse(
      'https://nominatim.openstreetmap.org/search?format=json&q=$_searchQuery'));
 // Print the response body to the console
 print("API Response: ${response.body}");
 if (response.statusCode == 200) {
    final data = jsonDecode(response.body) as List;
    if (data.isNotEmpty) {
      setState(() {
        _markers = data.map((result) {
          final lat = double.parse(result['lat']);
          final lng = double.parse(result['lon']);
          final newCenter = LatLng(lat, lng);
          return Marker(
            markerId: MarkerId(result['display_name']),
            position: newCenter,
            infoWindow: InfoWindow(title: result['display_name']),
          );
        }).toList();
      });
      // Schedule the camera update to happen after the build process is complete
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _controller.animateCamera(CameraUpdate.newLatLngZoom(_markers[0].position, 15));
      });
    }
 }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Map Search'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                labelText: 'Search',
                suffixIcon: IconButton(
                  icon: Icon(Icons.search),
                  onPressed: _searchPlace,
                ),
              ),
            ),
          ),
          Expanded(
            child: GoogleMap(
              onMapCreated: _onMapCreated,
              initialCameraPosition: CameraPosition(
                target: _center,
                zoom: 10,
              ),
              markers: Set.from(_markers),
            ),
          ),
        ],
      ),
    );
  }
}
