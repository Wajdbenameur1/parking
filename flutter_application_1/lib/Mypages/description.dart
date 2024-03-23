import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/Booking.dart';
import 'package:flutter_application_1/Mypages/text.dart';
import 'package:flutter_application_1/components/my_button.dart';

class DescriptionPage extends StatefulWidget {
  const DescriptionPage({Key? key}) : super(key: key);

  @override
  State<DescriptionPage> createState() => _DescriptionPageState();
}

class _DescriptionPageState extends State<DescriptionPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        centerTitle: true,
        title: const Text(
          'Parking Details',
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
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Your existing UI content here
                  // Image Space
                  Container(
                    height: 200, // Adjust height as needed
                    color: Colors.grey[300], // Placeholder color
                    child: Image.asset(
                      'lib/images/parking.jpg',
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(
                      height: 20), // Add some space between the image and text
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Parking Name',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const Text(
                        '31 Rue des Entrepreneurs, Tunis',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.normal,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(
                          height:
                              10), // Add some space between the address and rating
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.star,
                                color: Color.fromRGBO(255, 205, 41, 1.0),
                              ),
                              SizedBox(width: 5),
                              Text(
                                '5.0',
                                style: TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                          const Row(
                            children: [
                              Icon(
                                Icons.space_bar_rounded,
                                color: Color.fromRGBO(255, 205, 41, 1.0),
                              ),
                              SizedBox(width: 5),
                              Text(
                                '5 spaces available',
                                style: TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Image.asset(
                                'lib/images/money.png',
                                width: 25,
                                color: const Color.fromRGBO(255, 205, 41, 1.0),
                              ),
                              const SizedBox(width: 5),
                              const Text(
                                '5.00 dt/h',
                                style: TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const Text(
                            'About',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                // Navigate to the desired interface
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => const TextPage()),
                                );
                              },
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    'See all',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Color.fromRGBO(255, 205, 41, 1.0),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Text(
                        'Parking souterrain disponible à Charguia 2 .Parking situé ... Parking propre et bien entretenu.Un gardien va étre présent dans le parking...',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.normal),
                        maxLines: 3, // Limiting to 3 lines
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Column(
                        children: [
                          Text(
                            'Location',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 80, // Adjust height as needed
              color: const Color.fromRGBO(30, 53, 47, 1),
              child: MyButton(
                  text: 'Book Now',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const BookingPage()),
                    );
                  }
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
