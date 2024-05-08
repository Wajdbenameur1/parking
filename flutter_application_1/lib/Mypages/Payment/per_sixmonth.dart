import 'dart:convert';
import 'package:flutter_application_1/Mypages/App%20config/config.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:geocoding/geocoding.dart';

class PerSixMonthPage extends StatefulWidget {
  final double latitude;
  final double longitude;
  final String parkingId;
  final String userId;

  const PerSixMonthPage({
    Key? key,
    required this.latitude,
    required this.longitude,
    required this.parkingId,
    required this.userId,
  }) : super(key: key);

  @override
  State<PerSixMonthPage> createState() => _PerSixMonthPageState();
}

class _PerSixMonthPageState extends State<PerSixMonthPage> {
  String? _name;
  String? _address;
  String? _imageURL;

  @override
  void initState() {
    super.initState();
    _fetchParkingInfo();
  }

  Future<void> _fetchParkingInfo() async {
    final apiUrl = '${localhost}parking/getparking/${widget.parkingId}';
    final response = await http.get(Uri.parse(apiUrl));
    if (response.statusCode == 200) {
      final parkingInfo = json.decode(response.body);
      const defaultImageUrl = 'https://via.placeholder.com/200';

      await _fetchAddress(widget.latitude, widget.longitude);

      setState(() {
        _name = parkingInfo['name'];
        _address = _address;
        _imageURL = parkingInfo['imageUrl'] ?? defaultImageUrl;
      });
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
      setState(() {
        _address = 'Address not available';
      });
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
          'Per Six Months',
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
      body: _name == null
          ? const Center(child: CircularProgressIndicator())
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
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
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
                              const SizedBox(height: 10),
                              Text(
                                _address!,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.normal,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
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
