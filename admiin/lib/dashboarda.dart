import 'package:admiin/config.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:jwt_decoder/jwt_decoder.dart';

class Ticket {
  final String selectedMethod;
  final String selectedPlate;
  final DateTime arrivalDate;
  final DateTime departureDate;
  final String userId;
  final String parkingId;
  final String placeName;
  final String floorIndex;

  Ticket({
    required this.selectedMethod,
    required this.selectedPlate,
    required this.arrivalDate,
    required this.departureDate,
    required this.userId,
    required this.parkingId,
    required this.placeName,
    required this.floorIndex,
  });

  factory Ticket.fromJson(Map<String, dynamic> json) {
    return Ticket(
      selectedMethod: json['selectedMethod'] as String,
      selectedPlate: json['selectedPlate'] as String,
      arrivalDate: DateTime.parse(json['arrivalDate']),
      departureDate: DateTime.parse(json['departureDate']),
      userId: json['userId'] as String,
      parkingId: json['parkingId'] as String,
      placeName: json['selectedPlace']['name'] as String,
      floorIndex: json['selectedPlace']['floorIndex'] as String,
    );
  }
}

class Dashboarda extends StatefulWidget {
  final String token;
  const Dashboarda({Key? key, required this.token}) : super(key: key);

  @override
  State<Dashboarda> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboarda> {
  List<Ticket> tickets = [];
  late String adminEmail;

  @override
  void initState() {
    super.initState();
    if (widget.token.isNotEmpty) {
      Map<String, dynamic>? jwtDecodedToken = JwtDecoder.decode(widget.token);
      if (jwtDecodedToken != null && jwtDecodedToken.containsKey('email')) {
        adminEmail = jwtDecodedToken['email'];
        print(adminEmail);
        setState(() {
          fetchTickets();
        });
      } else {
        print('Email not found in token');
      }
    } else {
      print('Token is empty');
    }
  }

  Future<void> fetchTickets() async {
    try {
      final response = await http.get(
        Uri.parse('${localhost}ticket/admin/$adminEmail'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        setState(() {
          tickets = data.map((json) {
            try {
              return Ticket.fromJson(json);
            } catch (e) {
              print('Error parsing ticket: $e');
              return null;
            }
          }).where((ticket) => ticket != null).cast<Ticket>().toList();
          // Sort tickets to show the latest added first
          tickets.sort((a, b) => b.arrivalDate.compareTo(a.arrivalDate));
        });
      } else {
        throw Exception('Failed to load tickets');
      }
    } catch (e) {
      print('Error fetching tickets: $e');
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
          'Dashboard',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        toolbarHeight: 70,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(10.0)),
        ),
      ),
      body: SafeArea(
        child: ListView.builder(
          itemCount: tickets.length,
          itemBuilder: (BuildContext context, int index) {
            final ticket = tickets[index];
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.0),
                  color: const Color.fromRGBO(51, 81, 69, 1),
                ),
                child: ListTile(
                  title: Text(
                    'Plate: ${ticket.selectedPlate}',
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Arrival Date: ${ticket.arrivalDate}',
                        style: TextStyle(color: Colors.white),
                      ),
                      Text(
                        'Departure Date: ${ticket.departureDate}',
                        style: TextStyle(color: Colors.white),
                      ),
                      Text(
                        'User ID: ${ticket.userId}',
                        style: TextStyle(color: Colors.white),
                      ),
                      Text(
                        'Place Name: ${ticket.placeName}',
                        style: TextStyle(color: Colors.white),
                      ),
                      Text(
                        'Floor Index: ${ticket.floorIndex}',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
