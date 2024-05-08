// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/Configuration/contact_service.dart';
import 'package:flutter_application_1/Mypages/Configuration/notification.dart';
import 'package:flutter_application_1/Mypages/Configuration/privacy_policy.dart';
import 'package:flutter_application_1/Mypages/Configuration/question.dart';
import 'package:flutter_application_1/Mypages/Configuration/review.dart';

import 'package:flutter_application_1/components/searchfield.dart';

class LanguagePage extends StatefulWidget {
  final dynamic token;
  const LanguagePage({
    Key? key,
    required this.token,
  }) : super(key: key);

  @override
  State<LanguagePage> createState() => _LanguagePageState();
}

class _LanguagePageState extends State<LanguagePage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        centerTitle: true,
        title: const Text(
          'Language',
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
      body: Stack(
        children: [
          _buildLanguagePage(context),
          _buildPopupMessage(context),
        ],
      ),
    );
  }

  Widget _buildLanguagePage(BuildContext context) {
    return SafeArea(
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          double width = constraints.maxWidth;
          double height = constraints.maxHeight;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  const SearchField(
                    hintText: 'Search..',
                    obscureText: false,
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: width * 0.8,
                    alignment: Alignment.topLeft,
                    child: const Text(
                      'General',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15.0),
                  buildMenuItem(
                    'Notifications',
                    'lib/images/bell.png',
                    width,
                    () {
                      // Navigate to the Notifications screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const NotificationPage()),
                      );
                    },
                  ),
                  const SizedBox(height: 15.0),
                  buildMenuItem(
                    'Language',
                    'lib/images/world.png',
                    width,
                    () {
                      // Navigate to the Notifications screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LanguagePage(token: widget.token,)),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Help and Support',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15.0),
                  buildMenuItem(
                    'FAQ',
                    'lib/images/question.png',
                    width,
                    () {
                      // Navigate to the Notifications screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ChatPage(token: widget.token,)),
                      );
                    },
                  ),
                  const SizedBox(height: 15.0),
                  buildMenuItem(
                    'Contact Customer Service',
                    'lib/images/gear.png',
                    width,
                    () {
                      // Navigate to the Notifications screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const ContactServicePage()),
                      );
                    },
                  ),
                  const SizedBox(height: 15.0),
                  buildMenuItem(
                    'Feedback',
                    'lib/images/review.png',
                    width,
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const ReviewPage()),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Legal',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15.0),
                  buildMenuItem(
                    'Terms & conditions',
                    'lib/images/analyze.png',
                    width,
                    () {
                      // Navigate to the Notifications screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const PrivatePolicyPage()),
                      );
                    },
                  ),
                  const SizedBox(height: 15.0),
                  buildMenuItem(
                    'Privacy Policy',
                    'lib/images/secure.png',
                    width,
                    () {
                      // Navigate to the Notifications screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ChatPage(token: widget.token,)),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  buildBottomNavigationBar(width, height),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget buildMenuItem(
      String title, String imagePath, double width, void Function()? onTap) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Row(
            children: [
              Image.asset(imagePath, height: 33),
              const SizedBox(width: 15.0),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
              const Spacer(), // Use Spacer to push the icon to the end
              const Icon(Icons.arrow_forward_ios,
                  color: Colors.white), // Arrow icon
            ],
          ),
        ),
        const SizedBox(height: 6), // Adjust this space as needed
        Container(
          width: width * 0.93,
          height: 3, // Set height to make it visible
          decoration: const BoxDecoration(
            shape: BoxShape.rectangle,
            color: Color.fromRGBO(51, 81, 69, 1),
          ),
        ),
      ],
    );
  }

  Widget buildBottomNavigationBar(double width, double height) {
    return Stack(
      children: [
        Container(
          width: width, // Utilisez la largeur maximale disponible
          height: height * 0.085, // Définissez une hauteur fixe
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: const Color.fromRGBO(
                51, 81, 69, 1), // Couleur verte du rectangle
          ),
          child: Row(
              mainAxisAlignment: MainAxisAlignment
                  .spaceEvenly, // Répartit l'espace de manière égale entre les éléments
              children: [
                const Icon(Icons.home, color: Colors.white, size: 40),
                Image.asset('lib/images/location.png', height: 33),
                Image.asset('lib/images/ticket.png', height: 33),
                Image.asset('lib/images/configuration.png', height: 33),
              ]),
        ),
      ],
    );
  }
}

Widget _buildPopupMessage(BuildContext context) {
  return Stack(
    children: [
      // Semi-transparent background
      GestureDetector(
        onTap: () {
          // Close the popup message when tapping outside the popup
          Navigator.pop(context);
        },
        child: Container(
          color: Colors.black.withOpacity(0.3), // Adjust opacity as needed
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
        ),
      ),
      // Popup message
      Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.8,
          height: MediaQuery.of(context).size.height *
              0.2, // Adjust height as needed
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.all(20),
                child: Center(
                  child: Text(
                    'Select Language:',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  children: const [
                    Center(
                      child: Text(
                        'FR',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Center(
                      child: Text(
                        'EN',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  // Close the popup message
                  Navigator.pop(context);
                },
                child: const Center(
                  child: Text(
                    'Close',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}
