import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/App%20config/config.dart';
import 'package:flutter_application_1/Mypages/Park/booking.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_application_1/Mypages/Tickets/ticketdesign.dart';
import 'package:flutter_application_1/components/ticket.dart';
import 'package:flutter_application_1/Mypages/Tickets/history_page.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class MyTicketPage extends StatefulWidget {
  final dynamic token;
  final double userlongitude;
  final double userlatitude;

  MyTicketPage({
    Key? key,
    required this.token,
    required this.userlatitude,
    required this.userlongitude,
  }) : super(key: key);

  @override
  State<MyTicketPage> createState() => _MyTicketPageState();
}

class _MyTicketPageState extends State<MyTicketPage> {
  late String email = '';
  late String username = '';
  late String userId = '';
  late List<dynamic> tickets = [];
  late String _name = ''; // Define setter for _name
  late String _imageURL = ''; // Define setter for _imageURL

  @override
  void initState() {
    super.initState();
    if (widget.token != null) {
      Map<String, dynamic>? jwtDecodedToken = JwtDecoder.decode(widget.token);
      if (jwtDecodedToken != null) {
        email = jwtDecodedToken['email'];
        username = jwtDecodedToken['username'];
        userId = jwtDecodedToken['_id']; // Assign to userId
        print(userId);
        print('Type of _id from token: ${userId.runtimeType}');
        _fetchTicketsByUserId(userId);
      } else {
        print('Invalid token format');
      }
    } else {
      print('Token is null');
    }
    print('${_name}');
  }

  Future<void> _fetchTicketsByUserId(String userId) async {
    try {
      final response =
          await http.get(Uri.parse('${localhost}ticket/tickets/user/$userId'));
      if (response.statusCode == 200) {
        setState(() {
          tickets = jsonDecode(response.body);
        });
        print('${response.body}');
      } else {
        print('Failed to load tickets');
      }
    } catch (error) {
      print('Error fetching tickets: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        title: const Text(
          'My Tickets',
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
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Container(
                margin: const EdgeInsets.only(top: 20, right: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    GestureDetector(
                      onTap: () {
                        // Navigation logic for "In Progress" page
                      },
                      child: const Text(
                        'In Progress',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    GestureDetector(
                      onTap: () {
                        // Navigation logic for "History" page
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MyHistoryPage(
                              token: widget.token,
                              userlatitude: widget.userlatitude,
                              userlongitude: widget.userlongitude,
                            ),
                          ),
                        );
                      },
                      child: const Text(
                        'History',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              height: 5,
              width: MediaQuery.of(context).size.width, // Adjusted width
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(10),
                color: const Color.fromRGBO(51, 81, 69, 1),
              ),
            ),
            const SizedBox(height: 10),
        ListView.builder(
  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
  itemCount: tickets.length,
  itemBuilder: (context, index) {
    // Create ParkingPlace object from selectedPlace map
    ParkingPlace? selectedPlace = tickets[index]['selectedPlace'] != null
        ? ParkingPlace.fromJson(tickets[index]['selectedPlace'])
        : null;

    return Column(
      children: [
        SizedBox(
          height: 150,
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => TicketDesignPage(
                    selectedMethod: tickets[index]['selectedMethod'],
                    selectedPlate: tickets[index]['selectedPlate'],
                    money: tickets[index]['money'].toDouble() ?? 0.0,
                    arrivalDate: DateTime.parse(tickets[index]['arrivalDate']),
                    departureDate: DateTime.parse(tickets[index]['departureDate']),
                    latitude: tickets[index]['parkingLatitude'],
                    longitude: tickets[index]['parkingLongitude'],
                    userlatitude: widget.userlatitude,
                    userlongitude: widget.userlongitude,
                    token: widget.token,
                    selectedPlace: selectedPlace,
                    parkingId: tickets[index]['parkingId'] ?? "",
                  ),
                ),
              );
            },
            child: TicketCard(
              selectedPlace: selectedPlace,
              imageURL: _imageURL ??
                  'https://via.placeholder.com/200', // Pass image URL here
              parkingName: _name, // Pass parking name here
              arrivalDate: tickets[index]['arrivalDate'],
              departureDate: tickets[index]['departureDate'],
              selectedPlate: tickets[index]['selectedPlate'],
              selectedMethod: tickets[index]['selectedMethod'],
              money: tickets[index]['money'],
              latitude: tickets[index]['parkingLatitude'] != null
                  ? tickets[index]['parkingLatitude'].toString()
                  : 'Unknown',
              longitude: tickets[index]['parkingLongitude'] != null
                  ? tickets[index]['parkingLongitude'].toString()
                  : 'Unknown',
              parkingId: tickets[index]['parkingId'] ?? "",
            ),
          ),
        ),
        SizedBox(height: 10), // Add space between ticket cards
      ],
    );
  },
),


          ],
        ),
      ),
    );
  }
}
