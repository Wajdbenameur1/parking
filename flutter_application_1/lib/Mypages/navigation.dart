// ignore_for_file: avoid_print

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/location_service.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart' as location;

class NavigationPage extends StatefulWidget {
  const NavigationPage({Key? key}) : super(key: key);

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  final location.Location _locationController = location.Location();
  LatLng? _currentP;
  Completer<GoogleMapController>? _mapControllerCompleter;

  final TextEditingController _searchController = TextEditingController();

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
        title: const Text('Navigation Page'),
      ),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextFormField(
                    controller: _searchController,
                    textCapitalization: TextCapitalization.words,
                    decoration:
                        const InputDecoration(hintText: 'Search by city'),
                    onChanged: (value) {
                      print(value);
                    }),
              ),
              IconButton(
                onPressed: () async {
                  var place = await LocationService()
                      .getPlaceId(_searchController.text);
                  _goToPlace(place as Map<String, dynamic>);
                },
                icon: const Icon(Icons.search),
              )
            ],
          ),
          Expanded(
            child: _currentP == null
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : GoogleMap(
                    initialCameraPosition:
                        CameraPosition(target: _currentP!, zoom: 13),
                    onMapCreated: (GoogleMapController controller) {
                      if (!_mapControllerCompleter!.isCompleted) {
                        _mapControllerCompleter!.complete(controller);
                      }
                    },
                    markers: {
                      Marker(
                        markerId: const MarkerId("_currentLocation"),
                        icon: BitmapDescriptor.defaultMarkerWithHue(
                            BitmapDescriptor.hueBlue),
                        position: _currentP!,
                      ),
                    },
                  ),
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
      }
    });
  }

  Future<void> _goToPlace(Map<String, dynamic> place) async {
 final double lat = place['geometry']['location']['lat'];
 final double lng = place['geometry']['location']['lng'];

 // Use _mapControllerCompleter instead of _controller
 final GoogleMapController controller = await _mapControllerCompleter!.future;
 controller.animateCamera(CameraUpdate.newCameraPosition(
    CameraPosition(target: LatLng(lat, lng), zoom: 12),
 ));
}

}
