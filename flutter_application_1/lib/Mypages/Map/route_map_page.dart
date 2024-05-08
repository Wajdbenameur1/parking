// ignore_for_file: library_private_types_in_public_api, prefer_final_fields, avoid_print, curly_braces_in_flow_control_structures, constant_identifier_names

import 'dart:convert';
import 'dart:math';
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
  LocationData? _currentLocation;

  @override
  void initState() {
    super.initState();
    _addMarker(
        LatLng(widget.userLatitude, widget.userLongitude), 'User Location');
    _addMarker(LatLng(widget.parkingLatitude, widget.parkingLongitude),
        'Parking Location');
    _fetchRoute();
    _listenForLocationUpdates();
  }

  void _addMarker(LatLng position, String markerId,
      {Color color = Colors.red}) {
    final markerColor = markerId == 'Parking Location'
        ? BitmapDescriptor.hueBlue
        : BitmapDescriptor.hueRed;
    _markers.add(
      Marker(
        markerId: MarkerId(markerId),
        position: position,
        icon: BitmapDescriptor.defaultMarkerWithHue(markerColor),
      ),
    );
  }

  Future<void> _fetchRoute() async {
    final String apiUrl =
        'https://router.project-osrm.org/route/v1/driving/${widget.userLongitude},${widget.userLatitude};${widget.parkingLongitude},${widget.parkingLatitude}?geometries=geojson';
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      final decodedResponse = json.decode(response.body);
      final List<dynamic> routes = decodedResponse['routes'];
      if (routes.isNotEmpty) {
        final List<dynamic> routePoints = routes[0]['geometry']['coordinates'];
        setState(() {
          _routePoints =
              routePoints.map((point) => LatLng(point[1], point[0])).toList();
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
        _currentLocation = currentLocation;

        // Update user marker position
        _markers
            .removeWhere((marker) => marker.markerId.value == 'User Location');
        _addMarker(
            LatLng(currentLocation.latitude!, currentLocation.longitude!),
            'User Location');

        // Animate camera to new user position
        if (_controller != null) {
          _controller!.animateCamera(CameraUpdate.newLatLng(
              LatLng(currentLocation.latitude!, currentLocation.longitude!)));
        }

        // Change destination marker color to blue
        _markers.removeWhere(
            (marker) => marker.markerId.value == 'Parking Location');
        _addMarker(LatLng(widget.parkingLatitude, widget.parkingLongitude),
            'Parking Location',
            color: Colors.blue);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
          title: const Text(
            'Navigation Page',
            style: TextStyle(color: Colors.white),
          ),
          iconTheme: const IconThemeData(color: Colors.white)),
      body: Stack(
        children: [
          GoogleMap(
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
              _controller = controller;
            },
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
          ),
          if (_currentLocation != null)
            Positioned(
              bottom: 16.0,
              left: 16.0,
              child: Container(
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      spreadRadius: 1,
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                    
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'ETA: ${_calculateETA()}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16.0,
                        color: Color.fromRGBO(51, 81, 69, 1),
                      ),
                    ),
                    Text(
                      'Distance: ${_calculateDistance().toStringAsFixed(1)} km',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16.0,
                        color: Color.fromRGBO(51, 81, 69, 1)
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

  String _calculateETA() {
    if (_currentLocation == null || _routePoints.isEmpty) {
      return 'Calculating...';
    }

    double totalDistance = 0;
    for (int i = 0; i < _routePoints.length - 1; i++) {
      totalDistance += _distanceBetween(_routePoints[i], _routePoints[i + 1]);
    }

    double timeInHours =
        totalDistance / 60; // Assuming average speed is 60 km/h
    return '${timeInHours.toStringAsFixed(1)} hours';
  }

  double _distanceBetween(LatLng point1, LatLng point2) {
    const double PI = 3.1415926535897932;
    const double R = 6371.0; // Earth radius in km

    double lat1 = point1.latitude * PI / 180;
    double lon1 = point1.longitude * PI / 180;
    double lat2 = point2.latitude * PI / 180;
    double lon2 = point2.longitude * PI / 180;

    double dlon = lon2 - lon1;
    double dlat = lat2 - lat1;

    double a = (sin(dlat / 2) * sin(dlat / 2)) +
        (cos(lat1) * cos(lat2) * sin(dlon / 2) * sin(dlon / 2));
    double c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return R * c;
  }

  double _calculateDistance() {
    double totalDistance = 0;
    for (int i = 0; i < _routePoints.length - 1; i++) {
      totalDistance += _distanceBetween(_routePoints[i], _routePoints[i + 1]);
    }
    return totalDistance;
  }
}
