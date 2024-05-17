// ignore_for_file: avoid_print

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/Map/map_screen.dart';
import 'package:flutter_application_1/Mypages/Map/nearbyparks.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart' as location;

class NavigationPage extends StatefulWidget {
  final String userId;
  final dynamic token;
  const NavigationPage({Key? key, required this.userId, required this.token})
      : super(key: key);

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  final location.Location _locationController = location.Location();
  LatLng? _currentP;
  Completer<GoogleMapController>? _mapControllerCompleter;
  late double userlongitude = 0.0;
  late double userlatitude = 0.0;

  @override
  void initState() {
    super.initState();
    _mapControllerCompleter = Completer<GoogleMapController>();
    getLocationUpdates();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Navigation Page',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: _currentP != null
                ? CameraPosition(target: _currentP!, zoom: 13)
                : const CameraPosition(
                    target: LatLng(0, 0),
                    zoom: 1,
                  ),
            onMapCreated: (GoogleMapController controller) {
              if (!_mapControllerCompleter!.isCompleted) {
                _mapControllerCompleter!.complete(controller);
              }
            },
            onTap: (LatLng latLng) {
              setState(() {});
            },
          ),
          DraggableScrollableSheet(
            initialChildSize: 0.3,
            minChildSize: 0.15,
            maxChildSize: 0.3,
            builder: (BuildContext context, ScrollController scrollController) {
              return Container(
                decoration: const BoxDecoration(
                  color: Color.fromRGBO(30, 53, 47, 1),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: ListView(
                        controller: scrollController,
                        children: [
                          const SizedBox(
                            height: 40,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                bottom: 10.0,
                                left: 10.0,
                                right: 10.0), // Add space between buttons
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color: const Color.fromRGBO(
                                        255, 205, 41, 1)), // Set border color
                                borderRadius: BorderRadius.circular(
                                    8), // Set border radius
                              ),
                              child: ListTile(
                                leading: const Icon(Icons.location_on,
                                    color: Color.fromRGBO(255, 205, 41, 1)),
                                title: const Text(
                                  'Enter Destination',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                                subtitle: Text(
                                  'Search for a destination and find parking spots nearby',
                                  style: TextStyle(
                                      color: Colors.white.withOpacity(0.5)),
                                ),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => MapScreen(
                                              userId: widget.userId,
                                              userlongitude: userlongitude,
                                              userlatitude: userlatitude,
                                              token: widget.token,
                                            )),
                                  );
                                },
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                bottom: 10.0,
                                left: 10.0,
                                right: 10.0), // Add space between buttons

                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color: const Color.fromRGBO(
                                        255, 205, 41, 1)), // Set border color
                                borderRadius: BorderRadius.circular(
                                    8), // Set border radius
                              ),
                              child: ListTile(
                                leading: const Icon(Icons.local_parking,
                                    color: Color.fromRGBO(255, 205, 41, 1)),
                                title: const Text(
                                  'Find parking near me',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                                subtitle: Text(
                                  'Search for parking spots nearby',
                                  style: TextStyle(
                                      color: Colors.white.withOpacity(0.5)),
                                ),
                                tileColor: const Color.fromRGBO(51, 81, 65, 1),
                                onTap: () {
                                  print("navigating to nearbyparks interface");
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => NearbyParksPage(
                                          userId: widget.userId,
                                          token: widget.token),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Future<void> _cameraToPosition(LatLng pos) async {
    final GoogleMapController controller =
        await _mapControllerCompleter!.future;
    CameraPosition newCameraPosition = CameraPosition(target: pos, zoom: 13);
    controller.animateCamera(CameraUpdate.newCameraPosition(newCameraPosition));
  }

  Future<void> getLocationUpdates() async {
    bool serviceEnabled;
    location.PermissionStatus permissionGranted;

    serviceEnabled = await _locationController.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await _locationController.requestService();
      if (!serviceEnabled) {
        return;
      }
    }

    permissionGranted = await _locationController.hasPermission();
    if (permissionGranted == location.PermissionStatus.denied) {
      permissionGranted = await _locationController.requestPermission();
      if (permissionGranted != location.PermissionStatus.granted) {
        return;
      }
    }

    _locationController.onLocationChanged
        .listen((location.LocationData currentLocation) {
      if (currentLocation.latitude != null &&
          currentLocation.longitude != null) {
        setState(() {
          _currentP =
              LatLng(currentLocation.latitude!, currentLocation.longitude!);
          _cameraToPosition(_currentP!);
        });
        userlongitude = currentLocation.longitude ?? 0;
        userlatitude = currentLocation.latitude ?? 0;
      }
    });
  }
}
