// ignore_for_file: library_private_types_in_public_api, avoid_print, use_build_context_synchronously

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/App%20config/config.dart';
import 'package:flutter_application_1/Mypages/Park/description.dart';
import 'package:flutter_application_1/Mypages/Map/route_map_page.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:google_maps_flutter/google_maps_flutter.dart';

class NearbyParksPage extends StatefulWidget {
  final String userId;
  final dynamic token;
  const NearbyParksPage({
    Key? key,
    required this.userId,
    required this.token,
  }) : super(key: key);

  @override
  _NearbyParksPageState createState() => _NearbyParksPageState();
}

class _NearbyParksPageState extends State<NearbyParksPage> {
  GoogleMapController? mapController;
  Position? currentPosition;
  List<Map<String, dynamic>> parkings = [];

  @override
  void initState() {
    super.initState();
    print('user id is: ${widget.userId}');
    _getUserLocation();
  }

  Future<void> _getNearbyParks(double lat, double lng) async {
    /*final localIpAddress = await getLocalIpAddress();
    final apiUrl =
        'http://$localIpAddress:3000/parking/getParkingsNearby?lat=$lat&lng=$lng';
    final response = await http.get(Uri.parse(apiUrl));*/
    final apiUrl = '${localhost}parking/getParkingsNearby?lat=$lat&lng=$lng';
    final response = await http.get(Uri.parse(apiUrl));
    if (response.statusCode == 200) {
      setState(() {
        parkings = List<Map<String, dynamic>>.from(json.decode(response.body));
      });
    } else {
      print('Failed to load parking data. Status code: ${response.statusCode}');
    }
  }

  Future<void> _getUserLocation() async {
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    setState(() {
      currentPosition = position;
    });
    _getNearbyParks(position.latitude, position.longitude);
  }

  void _showParkingDetails(Map<String, dynamic>? parking) async {
    if (parking == null) {
      return; // Handle null parking object
    }
    List<Placemark> placemarks = await placemarkFromCoordinates(
      double.parse(parking['latitude']),
      double.parse(parking['longitude']),
    );

    // Assuming the first placemark has the most relevant information
    Placemark place = placemarks[0];

    // Construct the address string
    String address = '';
    if (place.street != null && place.street!.isNotEmpty) {
      address += place.street!;
    }
    if (place.postalCode != null && place.postalCode!.isNotEmpty) {
      if (address.isNotEmpty) {
        address += ', ';
      }
      address += place.postalCode!;
    }
    if (place.country != null && place.country!.isNotEmpty) {
      if (address.isNotEmpty) {
        address += ', ';
      }
      address += place.country!;
    }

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
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 1,
                      child: Image.network(
                        parking['imageUrl'] ??
                            'https://via.placeholder.com/200',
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
                              const Spacer(), // Add a spacer to push the navigation icon to the right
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
                                        builder: (context) => RouteMapPage(
                                          userLatitude:
                                              currentPosition!.latitude,
                                          userLongitude:
                                              currentPosition!.longitude,
                                          parkingLatitude: latitude,
                                          parkingLongitude: longitude,
                                          token: widget.token,
                                        ),
                                      ),
                                    );
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Parking ID is missing'),
                                      ),
                                    );
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  foregroundColor:
                                      const Color.fromRGBO(51, 81, 69, 1),
                                  backgroundColor:
                                      const Color.fromRGBO(255, 205, 41, 1),
                                  shape: const CircleBorder(),
                                ),
                                child: Container(
                                  width:
                                      48, // Adjust the width of the container
                                  height:
                                      48, // Adjust the height of the container
                                  alignment: Alignment
                                      .center, // Align the icon to the center of the container
                                  child: const Icon(
                                    Icons.directions,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Text(
                            address,
                            style: const TextStyle(
                                fontSize: 16, color: Colors.white),
                          ),
                          const SizedBox(height: 16),
                          // Wrap the buttons in a Row widget to place them next to each other

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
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
                                          userlatitude:
                                              currentPosition!.latitude,
                                          userlongitude:
                                              currentPosition!.longitude, token: widget.token,
                                        ),
                                      ),
                                    );
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content:
                                              Text('Parking ID is missing')),
                                    );
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        const Color.fromRGBO(51, 81, 69, 1),
                                    side: const BorderSide(
                                        color:
                                            Color.fromRGBO(255, 205, 41, 1))),
                                child: const Text('View Details',
                                    style: TextStyle(
                                      color: Color.fromRGBO(255, 205, 41, 1),
                                    )),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    print("opening nearbyparks page");
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 65, 1),
        title: const Text(
          'Nearby Parks',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: currentPosition == null
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Stack(children: [
              GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: LatLng(
                    currentPosition!.latitude,
                    currentPosition!.longitude,
                  ),
                  zoom: 14.0,
                ),
                onMapCreated: (GoogleMapController controller) {
                  setState(() {
                    mapController = controller;
                  });
                },
                markers: {
                  Marker(
                    markerId: const MarkerId("currentLocation"),
                    position: LatLng(
                      currentPosition!.latitude,
                      currentPosition!.longitude,
                    ),
                    infoWindow: const InfoWindow(title: "Your Location"),
                    icon: BitmapDescriptor.defaultMarkerWithHue(0.0),
                  ),
                  ...parkings.map((parking) {
                    String distanceValue = parking['distance']
                        .toString(); // Ensure distance is treated as a string
                    double distance = double.parse(distanceValue);
                    String distanceSnippet =
                        'Distance: ${distance.toStringAsFixed(2)} km';

                    return Marker(
                      markerId: MarkerId(parking['name']),
                      position: LatLng(double.parse(parking['latitude']),
                          double.parse(parking['longitude'])),
                      infoWindow: InfoWindow(
                        title: parking['name'],
                        snippet: distanceSnippet,
                      ),
                      icon: BitmapDescriptor.defaultMarkerWithHue(
                          BitmapDescriptor.hueAzure),
                      onTap: () {
                        _showParkingDetails(parking);
                      },
                    );
                  }),
                },
              ),
            ]),
    );
  }
}
