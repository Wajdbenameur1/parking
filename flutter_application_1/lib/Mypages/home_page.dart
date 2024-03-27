// ignore_for_file: unnecessary_null_comparison, avoid_print
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/account_page.dart';
import 'package:flutter_application_1/Mypages/configuration.dart';
import 'package:flutter_application_1/Mypages/navigation.dart';
import 'package:flutter_application_1/Mypages/ticket_page.dart';
import 'package:flutter_application_1/components/latestplaces.dart';
import 'package:flutter_application_1/components/nearyou.dart';
import 'package:flutter_application_1/components/searchfield.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class HomePage extends StatefulWidget {
  final dynamic token;

  const HomePage({
    Key? key,
    required this.token,
  }) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late String email;
  late String username;
  late String userId;
  @override
  void initState() {
    super.initState();
    if (widget.token != null) {
      Map<String, dynamic>? jwtDecodedToken = JwtDecoder.decode(widget.token);
      if (jwtDecodedToken != null && jwtDecodedToken.containsKey('email')) {
        email = jwtDecodedToken['email'];
        username = jwtDecodedToken['username'];
        userId = jwtDecodedToken['_id'];
        print(userId);
        print('Type of _id from token: ${userId.runtimeType}'); // Vérifiez le type de _id
      } else {
        // Gérer le cas où l'email n'est pas présent dans le token ou le token n'est pas décodé avec succès
        print('Email not found in token');
      }
    } else {
      // Gérer le cas où le token est null
      print('Token is null');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            double width = constraints.maxWidth;
            double height = constraints.maxHeight;

            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 25),
                      Align(
                        alignment: Alignment.topRight,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MyAccountPage(
                                    email: email,
                                    username: username,
                                    userId: userId),
                              ),
                            );
                          },
                          child: Container(
                            width: 50,
                            height: 50,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color.fromRGBO(51, 81, 69, 1),
                            ),
                            child: const Icon(
                              Icons.person,
                              size: 40,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: height * 0.03),
                      ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: width),
                        child: const SearchField(
                          hintText: 'Search..',
                          obscureText: false,
                        ),
                      ),
                      SizedBox(height: height * 0.03),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ConstrainedBox(
                            constraints: BoxConstraints(maxWidth: width * 0.4),
                            child: Padding(
                              padding: EdgeInsets.only(top: height * 0.01),
                              child: const Text(
                                'Near You',
                                style: TextStyle(
                                  fontSize: 22,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const Text(
                            'See all',
                            style: TextStyle(
                              color: Color.fromRGBO(255, 205, 41, 1),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: height * 0.02),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(minHeight: height * 0.15),
                          child: const Row(
                            children: [
                              NearYouCard(
                                parkingName: 'parking name',
                                address: 'address',
                                money: 'money',
                                distance: 'distance',
                              ),
                              NearYouCard(
                                parkingName: 'parking name',
                                address: 'address',
                                money: 'money',
                                distance: 'distance',
                              ),
                              NearYouCard(
                                parkingName: 'parking name',
                                address: 'address',
                                money: 'money',
                                distance: 'distance',
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: height * 0.03),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ConstrainedBox(
                            constraints: BoxConstraints(maxWidth: width * 0.4),
                            child: Padding(
                              padding: EdgeInsets.only(top: height * 0.01),
                              child: const Text(
                                'Latest Places',
                                style: TextStyle(
                                  fontSize: 22,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const Text(
                            'See all',
                            style: TextStyle(
                              color: Color.fromRGBO(255, 205, 41, 1),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: height * 0.02),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(minHeight: height * 0.01),
                          child: const Row(
                            children: [
                              LatestPlacesCard(
                                parkingName: 'parkingName',
                                address: 'address',
                                money: 'money',
                                distance: 'distance',
                              ),
                              LatestPlacesCard(
                                parkingName: 'parking name',
                                address: 'address',
                                money: 'money',
                                distance: 'distance',
                              ),
                              LatestPlacesCard(
                                parkingName: 'parking name',
                                address: 'address',
                                money: 'money',
                                distance: 'distance',
                              ),
                            ],
                          ),
                        ),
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

  Widget buildBottomNavigationBar(BuildContext context, dynamic token) {
    // Get the screen width
    double screenWidth = MediaQuery.of(context).size.width;

    return Container(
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
                    builder: (context) => HomePage(token: token),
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
                    builder: (context) =>  NavigationPage(token: token,),
                  ),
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
                    builder: (context) => MyTicketPage(token: token),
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
                    builder: (context) => ConfigurationPage(token: token),
                  ),
                );
              },
              child: Image.asset('lib/images/configuration.png', height: 33),
            ),
          ),
        ],
      ),
    );
  }
}
