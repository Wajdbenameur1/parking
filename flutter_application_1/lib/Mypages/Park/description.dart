// ignore_for_file: avoid_print, prefer_const_constructors

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/App%20config/config.dart';
import 'package:flutter_application_1/Mypages/Park/text.dart';
import 'package:flutter_application_1/components/my_button.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:geocoding/geocoding.dart';
import 'package:flutter_application_1/Mypages/Park/booking.dart';

class DescriptionPage extends StatefulWidget {
  final double latitude;
  final double longitude;
  final String parkingId;
  final String userId;

  const DescriptionPage({
    Key? key,
    required this.latitude,
    required this.longitude,
    required this.parkingId,
    required this.userId,
  }) : super(key: key);

  @override
  State<DescriptionPage> createState() => _DescriptionPageState();
}

class _DescriptionPageState extends State<DescriptionPage> {
  String? _name;
  double? _rating = 5.0;
  int? _availableSpaces;
  double? _pricePerHour;
  String? _description;
  String? _address;
  String? _imageURL;
  List<List<List<bool>>>? _parkingData;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchParkingInfo();
    _trackParkingVisit();
  }

Future<void> _fetchParkingInfo() async {
  print('Fetching parking info...');

  try {
    final apiUrl = '${localhost}parking/getparking/${widget.parkingId}';
    final response = await http.get(Uri.parse(apiUrl));
    if (response.statusCode == 200) {
      print('Parking info fetched successfully');
      final parkingInfo = json.decode(response.body);
      const defaultImageUrl = 'https://via.placeholder.com/200';

      await _fetchAddress(widget.latitude, widget.longitude);

      List<List<List<bool>>> parkingData = [];

      // Iterate over each floor
      for (var floor in parkingInfo['floors']) {
        List<List<bool>> floorData = [];
        if (floor['parkingData'] != null) {
          for (var row in floor['parkingData']) {
            List<bool> rowData = [];
            if (row is List) {
              for (var spot in row) {
                if (spot is bool) {
                  rowData.add(spot);
                } else {
                  // If the spot is not boolean, consider it as occupied
                  rowData.add(false);
                }
              }
            }
            floorData.add(rowData);
          }
        }
        parkingData.add(floorData);
      }

      setState(() {
        _isLoading = false;
        _name = parkingInfo['name'];
        _rating = parkingInfo['rating'] ?? 5.0;
        _availableSpaces = parkingInfo['places'];
        _pricePerHour = parkingInfo['price']?.toDouble();
        _description = parkingInfo['description'];
        _imageURL = parkingInfo['imageUrl'] ?? defaultImageUrl;
        _parkingData = parkingData;
      });
      print('${_parkingData}');
    } else {
      print('Failed to load parking information. Status code: ${response.statusCode}');
    }
  } catch (e) {
    print('Error fetching parking info: $e');
  }
}



  Future<void> _fetchAddress(double latitude, double longitude) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(latitude, longitude);
      if (placemarks.isNotEmpty) {
        setState(() {
          _address =
              '${placemarks[0].street ?? ''}, ${placemarks[0].subLocality ?? ''}, ${placemarks[0].locality ?? ''}, ${placemarks[0].postalCode ?? ''}, ${placemarks[0].country ?? ''}';
        });
      } else {
        setState(() {
          _address = 'Address not available';
        });
      }
    } catch (e) {
      print('Error fetching address: $e');
    }
  }

  Future<void> trackParkingVisit(String userId, String parkingId) async {
    try {
      final apiUrl = '${localhost}parkingV/visit';
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {"Content-Type": "application/json"},
        body: json
            .encode({"userId": widget.userId, "parkingId": widget.parkingId}),
      );

      if (response.statusCode == 200) {
        print('Visit tracked successfully');
      } else {
        print('Failed to track visit. Status code: ${response.statusCode}');
      }
    } catch (error) {
      print('Error tracking visit: $error');
    }
  }

  Future<void> _trackParkingVisit() async {
    await trackParkingVisit(widget.userId, widget.parkingId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        centerTitle: true,
        title: const Text(
          'Parking Details',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        toolbarHeight: 70,
        shape: const UnderlineInputBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(10.0)),
        ),
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          height: 200,
                          color: Colors.grey[300],
                          child: Image.network(
                            _imageURL!,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _name!,
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              _address!,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.normal,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      color: Color.fromRGBO(255, 205, 41, 1.0),
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      _rating!.toStringAsFixed(1),
                                      style:
                                          const TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.space_bar_rounded,
                                      color: Color.fromRGBO(255, 205, 41, 1.0),
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      '$_availableSpaces spaces available',
                                      style:
                                          const TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Image.asset(
                                      'lib/images/money.png',
                                      width: 25,
                                      color: const Color.fromRGBO(
                                          255, 205, 41, 1.0),
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      '${_pricePerHour?.toStringAsFixed(2)} dt/h',
                                      style:
                                          const TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                const Text(
                                  'About',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const TextPage()),
                                      );
                                    },
                                    child: const Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Text(
                                          'See all',
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Color.fromRGBO(
                                                255, 205, 41, 1.0),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              _description!,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.normal,
                              ),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Column(
                              children: [
                                const Text(
                                  'Location',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(
                                  height: 200, // Adjust height as needed
                                  child: GoogleMap(
                                    initialCameraPosition: CameraPosition(
                                      target: LatLng(
                                          widget.latitude, widget.longitude),
                                      zoom: 15,
                                    ),
                                    markers: {
                                      Marker(
                                        markerId:
                                            const MarkerId('parking_location'),
                                        position: LatLng(
                                            widget.latitude, widget.longitude),
                                        infoWindow: InfoWindow(
                                          title: _name ?? 'Parking',
                                          snippet: _address ?? 'Address',
                                        ),
                                      ),
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 80,
                    color: const Color.fromRGBO(30, 53, 47, 1),
                    child: MyButton(
                      text: 'Book Now',
                      onPressed: () {
                        if (_parkingData != null) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => BookingPage(
                                  parkingData: _parkingData ?? [],
                                  latitude: widget.latitude,
                                  longitude: widget.longitude,
                                  userId: widget.userId,
                                  parkingId: widget.parkingId),
                            ),
                          );
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
