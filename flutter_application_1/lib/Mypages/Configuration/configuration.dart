import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/Park/home_page.dart';
import 'package:flutter_application_1/Mypages/Configuration/language.dart';
import 'package:flutter_application_1/Mypages/Map/navigation.dart';
import 'package:flutter_application_1/Mypages/Configuration/notification.dart';
import 'package:flutter_application_1/Mypages/Configuration/privacy_policy.dart';
import 'package:flutter_application_1/Mypages/Configuration/question.dart';
import 'package:flutter_application_1/Mypages/Configuration/review.dart';
import 'package:flutter_application_1/Mypages/Configuration/terms.dart';
import 'package:flutter_application_1/Mypages/Tickets/ticket_page.dart';
import 'package:flutter_application_1/components/searchfield.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class ConfigurationPage extends StatefulWidget {
  final dynamic token;
  final double userlongitude;
  final double userlatitude;
String? parkingId;

 ConfigurationPage({
    Key? key,
    required this.token,
    required this.userlongitude,
    required this.userlatitude,
this.parkingId,
  }) : super(key: key);

  @override
  State<ConfigurationPage> createState() => _ConfigurationPageState();
}

class _ConfigurationPageState extends State<ConfigurationPage> {
  late String username;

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
          'Settings',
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
      body: SafeArea(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            double width = constraints.maxWidth;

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
                            MaterialPageRoute(
                                builder: (context) => LanguagePage(
                                      token: widget.token,
                                    )),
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
                            MaterialPageRoute(
                                builder: (context) => ChatPage(
                                      token: widget.token,
                                    )),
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
                                builder: (context) => const TermsPage()),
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
                            MaterialPageRoute(
                                builder: (context) =>
                                    const PrivatePolicyPage()),
                          );
                        },
                      ),
                    ]),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(
            bottom: 20.0,
            right: 20.0,
            left: 20.0), // Adjust the padding as needed
        child: buildBottomNavigationBar(context, widget.token),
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

  Widget buildBottomNavigationBar(BuildContext context, dynamic token) {
    Map<String, dynamic>? jwtDecodedToken = JwtDecoder.decode(widget.token);
    String userId = '';
    if (jwtDecodedToken != null && jwtDecodedToken.containsKey('email')) {
      userId = jwtDecodedToken['_id'] ?? '';
    }
    // Get the screen width
    double screenWidth = MediaQuery.of(context).size.width;

    return SafeArea(
      child: Container(
        width: screenWidth, // Set the width to match the screen width
        height: 70, // Adjust the height as needed
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: const Color.fromRGBO(51, 81, 69, 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HomePage(
                        token: token,
                      ),
                    ),
                  );
                },
                child: const Icon(Icons.home, color: Colors.white, size: 40),
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => NavigationPage(
                            userId: userId, token: widget.token)),
                  );
                },
                child: Image.asset('lib/images/location.png', height: 33),
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MyTicketPage(
                        token: token,
                        userlatitude: widget.userlatitude,
                        userlongitude: widget.userlongitude,
                    
                      ),
                    ),
                  );
                },
                child: Image.asset('lib/images/ticket.png', height: 33),
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ConfigurationPage(
                          token: token,
                          userlatitude: widget.userlatitude,
                          userlongitude: widget.userlongitude, parkingId: widget.parkingId,
                        ),
                      ));
                },
                child: Image.asset('lib/images/configuration.png', height: 33),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
