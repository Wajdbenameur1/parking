import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/description.dart';

class LatestPlacesCard extends StatelessWidget {
  const LatestPlacesCard({
    Key? key,
    required this.parkingName,
    required this.address,
    required this.money,
    required this.distance,
    this.iconSize = 100.0,
    this.cardWidth = 180.0,
    this.cardHeight = 240.0,
    
  }) : super(key: key);

  final String parkingName;
  final String address;
  final String money;
  final String distance;
  final double iconSize;
  final double cardWidth;
  final double cardHeight;
  

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Navigate to the destination when tapped
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const DescriptionPage()),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Container(
          width: cardWidth,
          height: cardHeight,
          decoration: BoxDecoration(
            color: const Color.fromRGBO(51, 81, 65, 1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              Icon(
                Icons.image,
                color: Colors.white,
                size: iconSize,
              ),
              const SizedBox(height: 10),
              Text(
                parkingName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              const SizedBox(height: 10),
              Text(
                address,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Image.asset('lib/images/money.png', width: 20),
                  const SizedBox(width: 4.5),
                  Text(
                    money,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Image.asset('lib/images/track.png', width: 22),
                  const SizedBox(width: 4),
                  Text(
                    distance,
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
      ),
    );
  }
}
