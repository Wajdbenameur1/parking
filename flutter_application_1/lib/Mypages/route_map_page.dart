// ignore_for_file: library_private_types_in_public_api, prefer_final_fields, avoid_print

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:location/location.dart';

class RouteMapPage extends StatefulWidget {
 final double userLatitude;
 final double userLongitude;
 final double parkingLatitude;
 final double parkingLongitude;

 const RouteMapPage({
    Key? key,
    required this.userLatitude,
    required this.userLongitude,
    required this.parkingLatitude,
    required this.parkingLongitude,
 }) : super(key: key);

 @override
 _RouteMapPageState createState() => _RouteMapPageState();
}

class _RouteMapPageState extends State<RouteMapPage> {
 Set<Marker> _markers = {};
 List<LatLng> _routePoints = [];
 GoogleMapController? _controller;

 @override
 void initState() {
    super.initState();
    _addMarker(LatLng(widget.userLatitude, widget.userLongitude), 'User Location');
    _addMarker(LatLng(widget.parkingLatitude, widget.parkingLongitude), 'Parking Location');
    _fetchRoute();
    _listenForLocationUpdates();
 }

void _addMarker(LatLng position, String markerId, {Color color = Colors.red}) {
 final markerColor = markerId == 'Parking Location' ? BitmapDescriptor.hueBlue : BitmapDescriptor.hueRed;
 _markers.add(
    Marker(
      markerId: MarkerId(markerId),
      position: position,
      icon: BitmapDescriptor.defaultMarkerWithHue(markerColor),
    ),
 );
}



  Future<void> _fetchRoute() async {
    final String apiUrl = 'https://router.project-osrm.org/route/v1/driving/${widget.userLongitude},${widget.userLatitude};${widget.parkingLongitude},${widget.parkingLatitude}?geometries=geojson';
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      final decodedResponse = json.decode(response.body);
      final List<dynamic> routes = decodedResponse['routes'];
      if (routes.isNotEmpty) {
        final List<dynamic> routePoints = routes[0]['geometry']['coordinates'];
        setState(() {
          _routePoints = routePoints.map((point) => LatLng(point[1], point[0])).toList();
        });
      }
    } else {
      print('Failed to fetch route. Status code: ${response.statusCode}');
    }
  }

 void _listenForLocationUpdates() async {
 Location location = Location();
 location.onLocationChanged.listen((LocationData currentLocation) {
    setState(() {
      // Update user marker position
      _markers.removeWhere((marker) => marker.markerId.value == 'User Location');
      _addMarker(LatLng(currentLocation.latitude!, currentLocation.longitude!), 'User Location');

      // Animate camera to new user position
      if (_controller != null) {
        _controller!.animateCamera(CameraUpdate.newLatLng(LatLng(currentLocation.latitude!, currentLocation.longitude!)));
      }

      // Change destination marker color to blue
      _markers.removeWhere((marker) => marker.markerId.value == 'Parking Location');
      _addMarker(LatLng(widget.parkingLatitude, widget.parkingLongitude), 'Parking Location', color: Colors.blue);
    });
 });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Route Map Page'),
      ),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: LatLng(widget.userLatitude, widget.userLongitude),
          zoom: 15,
        ),
        markers: _markers,
        polylines: {
          Polyline(
            polylineId: const PolylineId('route'),
            color: Colors.blue,
            points: _routePoints,
            width: 5,
          ),
        },
        onMapCreated: (GoogleMapController controller) {
        },
      ),
    );
  }
}
