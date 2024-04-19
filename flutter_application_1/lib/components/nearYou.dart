// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:geocoding/geocoding.dart';

class NearYouCard extends StatefulWidget {
  const NearYouCard({
    Key? key,
    required this.parkingName,
    required this.longitude,
    required this.latitude,
    required this.distance,
    required this.price,
    required this.imageURL,
  }) : super(key: key);

  final String parkingName;
  final double longitude;
  final double latitude;
  final String distance;
  final double price;
  final String? imageURL;

  @override
  _NearYouCardState createState() => _NearYouCardState();
}

class _NearYouCardState extends State<NearYouCard> {
  String get displayImageURL =>
      widget.imageURL ?? 'https://via.placeholder.com/200';
  String address = '';

  @override
  void initState() {
    super.initState();
    getAddressFromCoordinates();
  }

   Future<void> getAddressFromCoordinates() async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        widget.latitude,
        widget.longitude,
      );
      if (placemarks.isNotEmpty) {
        setState(() {
          // Concatenate address components to form a full address
          address = '${placemarks[0].subLocality ?? ''}, ${placemarks[0].locality ?? ''}, ${placemarks[0].postalCode ?? ''}, ${placemarks[0].country ?? ''}';
        });
      }
    } catch (e) {
      print('Error getting address: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return  Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          height: 160,
          decoration: BoxDecoration(
            color: const Color.fromRGBO(51, 81, 65, 1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.3,
                child: ClipRRect(
        borderRadius: BorderRadius.circular(10), // Adjust the radius as needed
        child: Image.network(
              
                  displayImageURL,
                  fit: BoxFit.cover,
                ),
              ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.parkingName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      address,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Image.asset('lib/images/money.png', width: 20),
                        const SizedBox(width: 5),
                        Text(
                          widget.price.toStringAsFixed(2), // Display price with 2 decimal places
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Image.asset('lib/images/track.png', width: 22),
                        const SizedBox(width: 4),
                        Text(
                         double.parse(widget.distance).toStringAsFixed(2),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      
    );
  }
}
