// ignore_for_file: file_names, library_private_types_in_public_api, avoid_print

import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';



class LatestPlacesCard extends StatefulWidget {
 const LatestPlacesCard({
    Key? key,
    required this.parkingName,
    required this.longitude,
    required this.latitude,
    this.imageURL, // Make imageURL nullable
 }) : super(key: key);

 final String parkingName;
 final double longitude;
 final double latitude;
 final String? imageURL; // Make imageURL nullable

 @override
 _LatestPlacesCardState createState() => _LatestPlacesCardState();
}

class _LatestPlacesCardState extends State<LatestPlacesCard> {
 String get displayImageURL =>
      widget.imageURL ?? 'https://via.placeholder.com/200'; // Use a default value or placeholder URL if imageURL is null

 String address = '';
 bool isLoading = true;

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
      print('address: ${widget.longitude},${widget.latitude}');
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
    // Use MediaQuery to get the screen width and height
    double screenWidth = MediaQuery.of(context).size.width;
  

    // Calculate card dimensions based on screen size
    double cardWidth = screenWidth * 0.5; // Adjusted to 60% of screen width
    

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        width: cardWidth,
        decoration: BoxDecoration(
          color: const Color.fromRGBO(51, 81, 65, 1),
          borderRadius: BorderRadius.circular(10), // Adjust the borderRadius for a capsule-like appearance
          border: Border.all(color: Colors.transparent), // Ensure no border is visible
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 5),
            // Use errorBuilder to handle image loading errors
            ClipRRect(
        borderRadius: BorderRadius.circular(10),
          child:  Image.network(
              displayImageURL,
              width: cardWidth * 0.8,
              height: cardWidth * 0.5, // Adjusted to 40% of card width
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                // Display a placeholder image if there's an error loading the image
                return Image.network(
                 'https://via.placeholder.com/200',
                 width: cardWidth * 0.8,
                 height: cardWidth * 0.5, // Adjusted to 40% of card width
                 fit: BoxFit.cover,
                );
              },
            ),),
            const SizedBox(height: 10),
            Flexible( // Use Flexible instead of Expanded
              child: Text(
                widget.parkingName,
                style: const TextStyle(
                 color: Colors.white,
                 fontSize: 18,
                 fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
            const SizedBox(height: 10),
            Flexible( // Use Flexible instead of Expanded
              child: Text(
               address,
                style: const TextStyle(
                 color: Colors.white,
                 fontSize: 14,
                ),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
 }
}
