// ignore_for_file: library_private_types_in_public_api, avoid_print, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/App%20config/config.dart';
import 'package:flutter_application_1/Mypages/Park/description.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class MapScreen extends StatefulWidget {
  final String userId;
  final double userlatitude;
  final double userlongitude;
  final dynamic token;
  const MapScreen(
      {Key? key,
      required this.userId,
      required this.userlongitude,
      required this.userlatitude,
      required this.token})
      : super(key: key);

  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController _controller;
  final LatLng _center = const LatLng(36.806389, 10.181667);
  late double? searchedLatitude;
  late double? searchedLongitude;
  List<Map<String, dynamic>> parkings = [];
  String _searchQuery = '';
  List<Marker> _parkingMarkers = [];
  List<Marker> _searchedPlaceMarker = [];

  @override
  void initState() {
    super.initState();
    _searchPlace();
  }

  void _onMapCreated(GoogleMapController controller) {
    _controller = controller;
  }

  Future<void> _getNearbyParks(double lat, double lng) async {
    final apiUrl =
        '${localhost}parking/getParkingsNearby?lat=$lat&lng=$lng'; // Replace with your actual backend URL
    final response = await http.get(Uri.parse(apiUrl));
    if (response.statusCode == 200) {
      setState(() {
        parkings = List<Map<String, dynamic>>.from(json.decode(response.body));
        _parkingMarkers = parkings.map((parking) {
          String distanceValue = parking['distance']
              .toString(); // Assuming 'distance' is returned by the API
          double distance = double.parse(distanceValue);
          String distanceSnippet =
              'Distance: ${distance.toStringAsFixed(2)} km';

          return Marker(
            markerId: MarkerId("parking_${parking['_id']}"),
            position: LatLng(double.parse(parking['latitude']),
                double.parse(parking['longitude'])),
            infoWindow: InfoWindow(
                title: parking['name'] ?? 'Parking', snippet: distanceSnippet),
            icon: BitmapDescriptor.defaultMarkerWithHue(
                BitmapDescriptor.hueAzure),
            onTap: () {
              print("clicked on the: ${parking['name']}");
              _showParkingDetails(parking);
            },
          );
        }).toList();
      });
    } else {
      print('Failed to load parking data. Status code: ${response.statusCode}');
    }
  }

  Future<void> _searchPlace() async {
    if (_searchQuery.isEmpty) return;

    final response = await http.get(Uri.parse(
        'https://nominatim.openstreetmap.org/search?format=json&q=$_searchQuery&countrycodes=TN'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as List;
      if (data.isNotEmpty) {
        final result = data.first;
        final lat = double.parse(result['lat']);
        final lng = double.parse(result['lon']);
        final newCenter = LatLng(lat, lng);
        searchedLatitude = lat;
        searchedLongitude = lng;
        setState(() {
          _searchedPlaceMarker = [
            Marker(
              markerId: MarkerId("${result['display_name']}"),
              position: newCenter,
              icon: BitmapDescriptor.defaultMarkerWithHue(
                  BitmapDescriptor.hueRed),
              infoWindow: InfoWindow(title: result['display_name']),
            ),
          ];
        });

        _controller.animateCamera(CameraUpdate.newLatLngZoom(newCenter, 15));
        _getNearbyParks(
            lat, lng); // Update nearby parks based on the searched place
      }
    }
  }

  void _showParkingDetails(Map<String, dynamic> parking) async {
    print("Showing parking details for: ${parking['name']}");
    List<Placemark> placemarks = await placemarkFromCoordinates(
      double.parse(parking['latitude']),
      double.parse(parking['longitude']),
    );

    Placemark place = placemarks.isNotEmpty ? placemarks[0] : const Placemark();
    print("About to show modal");
    showModalBottomSheet(
      backgroundColor: const Color.fromRGBO(51, 81, 65, 1),
      context: context,
      builder: (BuildContext context) {
        return SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Expanded(
                    flex: 1,
                    child: Image.network(
                      parking['imageUrl'] ?? 'https://via.placeholder.com/200',
                      height: 100,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Text(
                              parking['name'] ?? 'Name not available',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          place.street ?? 'Address not available',
                          style: const TextStyle(
                              fontSize: 16, color: Colors.white),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            final String? parkingId = parking['_id'];
                            final double latitude =
                                double.parse(parking['latitude']);
                            final double longitude =
                                double.parse(parking['longitude']);
                            if (parkingId != null) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DescriptionPage(
                                    parkingId: parkingId,
                                    latitude: latitude,
                                    longitude: longitude,
                                    userId: widget.userId,
                                    userlongitude: widget.userlongitude,
                                    userlatitude: widget.userlatitude,
                                    token: widget.token,
                                  ),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('Parking ID is missing')),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color.fromRGBO(51, 81, 69, 1),
                              side: const BorderSide(
                                  color: Color.fromRGBO(255, 205, 41, 1))),
                          child: const Text('View Details',
                              style: TextStyle(
                                color: Color.fromRGBO(255, 205, 41, 1),
                              )),
                        ),
                      ],
                    ),
                  ),
                ]),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        title: const Text(
          'Search destination',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          GoogleMap(
            onMapCreated: _onMapCreated,
            initialCameraPosition: CameraPosition(
              target: _center,
              zoom: 10,
            ),
            markers: {..._searchedPlaceMarker, ..._parkingMarkers}.toSet(),
            onTap: (_) {
              FocusScope.of(context)
                  .unfocus(); // Dismiss keyboard when tapping on map
            },
          ),
          Positioned(
            top: 16.0,
            left: 16.0,
            right: 16.0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30.0),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      onChanged: (value) {
                        setState(() {
                          _searchQuery = value;
                        });
                      },
                      onSubmitted: (value) {
                        _searchPlace(); // Call _searchPlace when Enter key is pressed
                      },
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Search',
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.search,
                      color: Color.fromRGBO(51, 81, 69, 1),
                    ),
                    onPressed: _searchPlace,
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
