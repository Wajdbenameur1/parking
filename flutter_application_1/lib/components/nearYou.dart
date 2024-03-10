import 'package:flutter/material.dart';

class NearYouCard extends StatelessWidget {
  const NearYouCard({
    Key? key,
    required this.parkingName,
    required this.address,
    required this.money,
    required this.distance,
  }) : super(key: key);

  final String parkingName;
  final String address;
  final String money;
  final String distance;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9, // Adjusted width based on screen size
        height: 160,
        decoration: BoxDecoration(
          color: const Color.fromRGBO(51, 81, 65, 1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.3, // Adjusted width based on screen size
              child: const Icon(
                Icons.image,
                color: Colors.white,
                size: 120,
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    parkingName,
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
          ],
        ),
      ),
    );
  }
}
