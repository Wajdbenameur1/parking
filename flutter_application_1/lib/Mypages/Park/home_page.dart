// ignore_for_file: avoid_print, no_leading_underscores_for_local_identifiers
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/Account/account_page.dart';
import 'package:flutter_application_1/Mypages/App%20config/config.dart';
import 'package:flutter_application_1/Mypages/Configuration/configuration.dart';
import 'package:flutter_application_1/Mypages/Park/description.dart';
import 'package:flutter_application_1/Mypages/Map/navigation.dart';
import 'package:flutter_application_1/Mypages/Tickets/ticket_page.dart';
import 'package:flutter_application_1/components/LatestPlaces.dart';
import 'package:flutter_application_1/components/nearYou.dart';
import 'package:flutter_application_1/components/searchField.dart';
import 'package:http/http.dart' as http;
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:location/location.dart';
import 'dart:convert';

class HomePage extends StatefulWidget {
  final dynamic token;
  final String? parkingId;

  const HomePage({
    Key? key,
    required this.token,
    this.parkingId,
  }) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late String email = '';
  late String username = '';
  late String userId = '';
  late List<dynamic> nearbyParkings = [];
  late List<dynamic> latestParkings = [];
  late double userlatitude = 0.0;
  late double userlongitude = 0.0;
  @override
  void initState() {
    super.initState();
    if (widget.token != null) {
      Map<String, dynamic>? jwtDecodedToken = JwtDecoder.decode(widget.token);
      if (jwtDecodedToken.containsKey('email')) {
        email = jwtDecodedToken['email'];
        username = jwtDecodedToken['username'];
        userId = jwtDecodedToken['_id'];
        print(userId);
        print('Type of _id from token: ${userId.runtimeType}');
      } else {
        print('Email not found in token');
      }
    } else {
      print('Token is null');
    }
    fetchNearbyParkings();
    fetchLatestVisitedParkings();
  }

  Future<void> fetchNearbyParkings() async {
    try {
      Location location = Location();
      bool _serviceEnabled;
      PermissionStatus _permissionGranted;
      LocationData _locationData;

      _serviceEnabled = await location.serviceEnabled();
      if (!_serviceEnabled) {
        _serviceEnabled = await location.requestService();
        if (!_serviceEnabled) {
          return;
        }
      }

      _permissionGranted = await location.hasPermission();
      if (_permissionGranted == PermissionStatus.denied) {
        _permissionGranted = await location.requestPermission();
        if (_permissionGranted != PermissionStatus.granted) {
          return;
        }
      }

      _locationData = await location.getLocation();
      userlatitude = _locationData.latitude!;
      userlongitude = _locationData.longitude!;
      print('Latitude: $userlatitude, Longitude: $userlongitude');
      /*  final localIpAddress = await getLocalIpAddress();
      final apiUrl =
          Uri.parse('http://$localIpAddress:3000/parking/getParkingsNearby')
              .replace(queryParameters: {
        'lat': userLatitude.toString(),
        'lng': userLongitude.toString(),
      });*/
      final apiUrl = Uri.parse('${localhost}parking/getParkingsNearby')
          .replace(queryParameters: {
        'lat': userlatitude.toString(),
        'lng': userlongitude.toString(),
      });
      final response = await http.get(apiUrl);
      print('Parking Nearby data : ${response.body}');
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        setState(() {
          nearbyParkings = data;
        });
      } else {
        print('Failed to load nearby parkings');
      }
    } catch (error) {
      print('Error fetching nearby parkings: $error');
    }
  }

  Future<void> fetchLatestVisitedParkings() async {
    try {
      /*  final localIpAddress = await getLocalIpAddress();
      final apiUrl = Uri.parse(
          'http://$localIpAddress:3000/parkingV/latestVisited?userId=$userId');
      final response = await http.get(apiUrl);*/
      final apiUrl =
          Uri.parse('${localhost}parkingV/latestVisited?userId=$userId');
      final response = await http.get(apiUrl);
      if (response.statusCode == 200) {
        print('API Response: ${response.body}');
        final data = json.decode(response.body);
        if (data is List) {
          setState(() {
            latestParkings = data;
          });
        } else {
          print('Error parsing latest visited parkings');
        }
      } else {
        print(
            'Failed to fetch latest visited parkings. Status code: ${response.statusCode}');
      }
    } catch (error) {
      print('Error fetching latest visited parkings: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            double width = constraints.maxWidth;
            double height = constraints.maxHeight;

            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MyAccountPage(
                              email: email,
                              username: username,
                              userId: userId,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color.fromRGBO(51, 81, 69, 1),
                        ),
                        child: const Icon(
                          Icons.person,
                          size: 40,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(height: height * 0.03),
                    ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: width),
                      child: const SearchField(
                        hintText: 'Search..',
                        obscureText: false,
                      ),
                    ),
                    SizedBox(height: height * 0.03),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: width * 0.4),
                          child: Padding(
                            padding: EdgeInsets.only(top: height * 0.01),
                            child: const Text(
                              'Near You',
                              style: TextStyle(
                                fontSize: 22,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const Text(
                          'See all',
                          style: TextStyle(
                            color: Color.fromRGBO(255, 205, 41, 1),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    SizedBox(
                      height: height * 0.15,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: nearbyParkings.length,
                        itemBuilder: (BuildContext context, int index) {
                          final parking = nearbyParkings[index];
                          // Ensure the input strings are not null or empty
                          String? longitudeStr =
                              parking['longitude'] as String?;
                          String? latitudeStr = parking['latitude'] as String?;
                          if (longitudeStr == null ||
                              longitudeStr.isEmpty ||
                              latitudeStr == null ||
                              latitudeStr.isEmpty) {
                            // Handle the case where longitude or latitude is null or empty
                            // For example, you might want to skip this item or show an error message
                            return const SizedBox
                                .shrink(); // Return an empty widget if the data is invalid
                          }

                          // Now, parse the strings to doubles
                          double longitude = double.parse(longitudeStr);
                          double latitude = double.parse(latitudeStr);

                          String distance = parking['distance'].toString();
                          String imageURL = parking['imageURL'] ??
                              'https://via.placeholder.com/200';
                          double price = 0;
                          if (parking['pricing'] != null &&
                              parking['pricing']['perHour'] != null) {
                            price = double.tryParse(
                                    parking['pricing']['perHour'].toString()) ??
                                0;
                          }
                          print('userlatitude: $userlatitude');
                          print('userlongitude: $userlongitude');
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DescriptionPage(
                                    parkingId: parking['_id']
                                        .toString(), // Assuming parking has an _id field
                                    latitude: latitude,
                                    longitude: longitude,
                                    userId: userId,
                                    userlatitude: userlatitude,
                                    userlongitude: userlongitude,
                                    token: widget.token,
                                  ),
                                ),
                              );
                            },
                            child: NearYouCard(
                              parkingName: parking['name'],
                              longitude: longitude,
                              latitude: latitude,
                              distance: distance,
                              imageURL: imageURL,
                              price: price,
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: height * 0.03),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: width * 0.4),
                          child: Padding(
                            padding: EdgeInsets.only(top: height * 0.01),
                            child: const Text(
                              'Latest Places',
                              style: TextStyle(
                                fontSize: 22,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const Text(
                          'See all',
                          style: TextStyle(
                            color: Color.fromRGBO(255, 205, 41, 1),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    SizedBox(
                      height: height * 0.3,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: latestParkings.length,
                        itemBuilder: (BuildContext context, int index) {
                          final place = latestParkings[index];
                          double? longitude = double.tryParse(
                              place['parkingId']?['longitude'] as String? ??
                                  '');
                          double? latitude = double.tryParse(
                              place['parkingId']?['latitude'] as String? ?? '');

                          if (longitude == null || latitude == null) {
                            print(
                                'Failed to parse longitude or latitude for parking ID: ${place['parkingId']?['_id']}');
                            return const SizedBox
                                .shrink(); // Return an empty widget if parsing fails
                          }

                          String parkingName = place['parkingId']['name'] ?? '';
                          String parkingI =
                              place['parkingId']['_id'].toString();
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DescriptionPage(
                                    parkingId: parkingI,
                                    latitude: latitude,
                                    longitude: longitude,
                                    userId: userId,
                                    userlatitude: userlatitude,
                                    userlongitude: userlongitude,
                                    token: widget.token,
                                  ),
                                ),
                              );
                            },
                            child: LatestPlacesCard(
                              parkingName: parkingName,
                              longitude: longitude,
                              latitude: latitude,
                              imageURL: place['parkingId']['imageURL'],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 20.0, right: 20.0, left: 20.0),
        child: buildBottomNavigationBar(context, widget.token),
      ),
    );
  }

  Widget buildBottomNavigationBar(BuildContext context, dynamic token) {
    Map<String, dynamic>? jwtDecodedToken = JwtDecoder.decode(widget.token);
    String userId = '';
    if (jwtDecodedToken != null && jwtDecodedToken.containsKey('email')) {
      userId = jwtDecodedToken['_id'] ?? '';
    }
    double screenWidth = MediaQuery.of(context).size.width;
    return Container(
      width: screenWidth,
      height: 70,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: const Color.fromRGBO(51, 81, 69, 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HomePage(
                    token: token,
                  ),
                ),
              );
            },
            child: const Icon(Icons.home, color: Colors.white, size: 40),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      NavigationPage(userId: userId, token: widget.token),
                ),
              );
            },
            child: Image.asset('lib/images/location.png', height: 33),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MyTicketPage(token: token, userlatitude: userlatitude, userlongitude: userlongitude,),
                ),
              );
            },
            child: Image.asset('lib/images/ticket.png', height: 33),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ConfigurationPage(token: token, userlatitude: userlatitude, userlongitude: userlongitude,),
                ),
              );
            },
            child: Image.asset('lib/images/configuration.png', height: 33),
          ),
        ],
      ),
    );
  }
}
