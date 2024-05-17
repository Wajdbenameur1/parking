import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/App%20config/config.dart';
import 'package:flutter_application_1/Mypages/Park/booking.dart';
import 'package:geocoding/geocoding.dart';

class TicketCard extends StatefulWidget {
  final ParkingPlace? selectedPlace;
  final String imageURL;
  final String parkingName; // Add parkingName parameter
  final String arrivalDate;
  final String departureDate;
  final String selectedPlate;
  final String selectedMethod;
  final int money;
  final String? longitude;
  final String? latitude;
  final String parkingId;

  const TicketCard({
    Key? key,
    required this.selectedPlace,
    required this.imageURL,
    required this.parkingName, // Add parkingName here
    required this.arrivalDate,
    required this.departureDate,
    required this.selectedPlate,
    required this.selectedMethod,
    required this.money,
    required this.longitude,
    required this.latitude,
    required this.parkingId,
  }) : super(key: key);

  @override
  _TicketCardState createState() => _TicketCardState();
}

class _TicketCardState extends State<TicketCard> {
  late String _address = '';
  String? _name;
  String? _imageURL;

  @override
  void initState() {
    super.initState();
    print('${widget.longitude} - ${widget.latitude}');
    _fetchParkingInfo();
    _fetchAddress();
  }

  Future<void> _fetchParkingInfo() async {
    try {
      final apiUrl = '${localhost}parking/getparking/${widget.parkingId}';
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final parkingInfo = json.decode(response.body);
        const defaultImageUrl = 'https://via.placeholder.com/200';

        setState(() {
          _name = parkingInfo['name'];
          _imageURL = parkingInfo['imageUrl'] ?? defaultImageUrl;
        });
      } else {
        print(
            'Failed to load parking information. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching parking information: $e');
    }
  }

  Future<void> _fetchAddress() async {
    double latitude = double.tryParse(widget.latitude ?? '') ?? 0.0;
    double longitude = double.tryParse(widget.longitude ?? '') ?? 0.0;

    if (latitude != 0.0 && longitude != 0.0) {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(latitude, longitude);
      if (placemarks.isNotEmpty) {
        setState(() {
          _address = placemarks[0].street ?? '';
        });
      }
    }
  }

  String _formatDate(String dateTime) {
    DateTime parsedDate = DateTime.parse(dateTime);
    return '${parsedDate.day}/${parsedDate.month}/${parsedDate.year}';
  }

  String _formatTime(String dateTime) {
    DateTime parsedDate = DateTime.parse(dateTime);
    return '${parsedDate.hour}:${parsedDate.minute}';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        height: 160,
        decoration: BoxDecoration(
          color: const Color.fromRGBO(51, 81, 65, 1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Parking Image
            Container(
              width: 120,
              height: 160,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  bottomLeft: Radius.circular(10),
                ),
                image: DecorationImage(
                  image: NetworkImage(
                      _imageURL ?? 'https://via.placeholder.com/200'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _name ?? '', // Display parking name here
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(children: [
                      const Icon(
                        Icons.location_on,
                        color: Colors.white,
                        size: 18,
                      ),
                      Text(
                        _address,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ]),
                    const SizedBox(height: 5),
                    Row(children: [
                      const Icon(
                        Icons.calendar_today,
                        color: Colors.white,
                        size: 18,
                      ),
                      Text(
                        '${_formatDate(widget.arrivalDate)} ${_formatTime(widget.arrivalDate)}',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ]),
                    const SizedBox(height: 5),
                    Text(
                      ' - ${_formatDate(widget.departureDate)} ${_formatTime(widget.departureDate)}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(
                          Icons.attach_money,
                          color: Colors.white,
                          size: 18,
                        ),
                        Text(
                          '${widget.money}',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
