import 'dart:convert';

import 'package:flutter_application_1/Mypages/App%20config/config.dart';
import 'package:flutter_application_1/Mypages/Map/route_map_page.dart';
import 'package:flutter_application_1/Mypages/Park/booking.dart';
import 'package:flutter_application_1/Mypages/Park/home_page.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class TicketDesignPage extends StatefulWidget {
  final String selectedMethod;
  final String selectedPlate;
  final double? money;
  final DateTime? arrivalDate;
  final DateTime? departureDate;
  final double latitude;
  final double longitude;
  final double userlatitude;
  final double userlongitude;
  final dynamic token;
  final ParkingPlace? selectedPlace;
  final String parkingId;

  const TicketDesignPage({
    Key? key,
    required this.selectedMethod,
    required this.selectedPlate,
    required this.money,
    required this.arrivalDate,
    required this.departureDate,
    required this.latitude,
    required this.longitude,
    required this.userlatitude,
    required this.userlongitude,
    required this.token,
    required this.parkingId,
    this.selectedPlace,
  }) : super(key: key);

  @override
  State<TicketDesignPage> createState() => _TicketDesignPageState();
}

class _TicketDesignPageState extends State<TicketDesignPage> {
  late String email = '';
  late String username = '';
  late String userId = '';
  final DateFormat _dateFormat = DateFormat('yyyy-MM-dd HH:mm');

  @override
  void initState() {
    super.initState();
    print('heyyyyy');
    print('${widget.latitude} - ${widget.longitude} - ${widget.parkingId} }');
    if (widget.token != null) {
      Map<String, dynamic>? jwtDecodedToken = JwtDecoder.decode(widget.token);
      if (jwtDecodedToken!.containsKey('email')) {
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
  }

  Future<void> _createTicket() async {
  final url = '${localhost}ticket/tickets'; // Replace with your backend API endpoint
  try {
    // Check if a ticket already exists for the user and parking ID
    final response = await http.get(
      Uri.parse('$url/user/$userId/parking/${widget.parkingId}'),
    );

    if (response.statusCode == 200) {
      print('Ticket already exists');
      // Handle case where ticket already exists
      // For example, navigate to a page showing the existing ticket
    } else if (response.statusCode == 404) {
      // If ticket doesn't exist, create a new one
      final creationResponse = await http.post(
        Uri.parse(url),
        headers: <String, String>{
          'Content-Type': 'application/json',
        },
        body: jsonEncode(<String, dynamic>{
          'selectedMethod': widget.selectedMethod,
          'selectedPlate': widget.selectedPlate,
            'selectedPlace': widget.selectedPlace,
          'money': widget.money,
          'arrivalDate': widget.arrivalDate?.toIso8601String(),
          'departureDate': widget.departureDate?.toIso8601String(),
          'parkingLatitude': widget.latitude,
          'parkingLongitude': widget.longitude,
          'userId': userId,
          'parkingId': widget.parkingId,
        }),
      );

      if (creationResponse.statusCode == 201) {
        // Ticket created successfully
        print('Ticket created successfully');
      } else {
        // Error creating ticket
        print('Failed to create ticket. Status code: ${creationResponse.statusCode}');
        print('Response body: ${creationResponse.body}');
      }
    } else {
      print('Failed to check for existing ticket. Status code: ${response.statusCode}');
      print('Response body: ${response.body}');
    }
  } catch (error) {
    print('Error creating ticket: $error');
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        centerTitle: true,
        title: const Text(
          'Ticket Design',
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
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    height: 180, // Adjust height as needed
                    width: 120,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius:
                          BorderRadius.circular(10.0), // Rounded corners
                      border: Border.all(
                        color:
                            const Color.fromRGBO(51, 81, 69, 1), // Border color
                        width: 5.0, // Border width
                      ),
                    ),
                    child: Center(
                      child: Transform.rotate(
                        angle: -1.6, // Adjust rotation angle as needed
                        child: Image.asset(
                          'lib/images/carr.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: Column(
                    children: [
                      Text(
                        'Floor ${widget.selectedPlace?.floorIndex}',
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 36),
                      ),
                      Text(
                        '${widget.selectedPlace?.name}',
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 22),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Center(
                  child: Container(
                    height: 280, // Adjust height as needed
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(51, 81, 69, 1),
                      borderRadius:
                          BorderRadius.circular(10.0), // Rounded corners
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabelValueRow(
                            label: 'Arrival:',
                            value: _dateFormat.format(widget.arrivalDate!),
                          ),
                          const SizedBox(height: 10),
                          _buildLabelValueRow(
                            label: 'Departure:',
                            value: _dateFormat.format(widget.departureDate!),
                          ),
                          const SizedBox(height: 10),
                          _buildLabelValueRow(
                            label: 'Price:',
                            value: widget.money?.toStringAsFixed(2) ?? "",
                          ),
                          const SizedBox(height: 10),
                          _buildLabelValueRow(
                            label: 'Payment Method:',
                            value: widget.selectedMethod,
                          ),
                          const SizedBox(height: 10),
                          _buildLabelValueRow(
                            label: 'Plate Number:',
                            value: widget.selectedPlate,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () async {
                            await _createTicket();
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    HomePage(token: widget.token),
                              ),
                            );
                          },
                          child: const Text(
                            'Done',
                            style: TextStyle(
                              color: Color.fromRGBO(255, 205, 41, 1),
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () async {
                            await _createTicket();
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RouteMapPage(
                                  userLatitude: widget.userlatitude,
                                  userLongitude: widget.userlongitude,
                                  parkingLatitude: widget.latitude,
                                  parkingLongitude: widget.longitude,
                                  token: widget.token,
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color.fromRGBO(51, 81, 69, 1),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            minimumSize: const Size(150, 50),
                          ),
                          child: const Text(
                            'Open Navigation',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                            ),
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
      ),
    );
  }

  Widget _buildLabelValueRow({required String label, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }
}
