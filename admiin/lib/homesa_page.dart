// ignore_for_file: prefer_const_constructors

import 'package:admiin/GestionLicense.dart';
import 'package:admiin/supervisor.dart';
import 'package:admiin/update.dart';
import 'package:admiin/user_management.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  final String token;
  const HomePage({Key? key, required this.token}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        centerTitle: true,
        title: const Text(
          'Home Page',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          const SizedBox(height: 70),
          Row(
            children: [
              const SizedBox(width: 20),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => SupervisorPage(token: widget.token,)),
                      );
                    },
                    child: Stack(
                      children: [
                        Container(
                          width: 180, // Nouvelle largeur de l'image
                          height: 300, // Nouvelle hauteur de l'image
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.0),
                            color: const Color.fromRGBO(51, 81, 69, 1),
                          ),
                        ),
                        Positioned(
                          top: 40,
                          left: 27,
                          child: Image.asset(
                            'lib/images/supervisor.png',
                            width: 130, // Nouvelle largeur de l'image
                            height: 130, // Nouvelle hauteur de l'image
                            fit: BoxFit.cover,
                          ),
                        ),
                        const Positioned(
                          top: 230,
                          left:
                              20, // Adjust this value to position the text horizontally
                          child: SizedBox(
                            width:
                                140, // Adjust this value according to your container width
                            child: Center(
                              child: Text(
                                'Supervisor Management',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 10),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => GestionLicense(
                                  token: widget.token,
                                )),
                      );
                    },
                    child: Stack(
                      children: [
                        Container(
                          width: 180, // Nouvelle largeur de l'image
                          height: 300, // Nouvelle hauteur de l'image
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.0),
                            color: const Color.fromRGBO(51, 81, 69, 1),
                          ),
                        ),
                        Positioned(
                          top: 40,
                          left: 30,
                          child: Image.asset(
                            'lib/images/license.png',
                            width: 130, // Nouvelle largeur de l'image
                            height: 130, // Nouvelle hauteur de l'image
                            fit: BoxFit.cover,
                          ),
                        ),
                        const Positioned(
                          top: 230,
                          left:
                              30, // Adjust this value to position the text horizontally
                          child: SizedBox(
                            width:
                                120, // Adjust this value according to your container width
                            child: Center(
                              child: Text(
                                'License Management',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          Row(
            children: [
              const SizedBox(width: 20),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Updatepage()),
                      );
                    },
                    child: Stack(
                      children: [
                        Container(
                          width: 180, // Nouvelle largeur de l'image
                          height: 300, // Nouvelle hauteur de l'image
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.0),
                            color: const Color.fromRGBO(51, 81, 69, 1),
                          ),
                        ),
                        Positioned(
                          top: 40,
                          left: 10,
                          child: Image.asset(
                            'lib/images/update.png',
                            width: 130, // Nouvelle largeur de l'image
                            height: 130, // Nouvelle hauteur de l'image
                            fit: BoxFit.cover,
                          ),
                        ),
                        const Positioned(
                          top: 220,
                          left:
                              30, // Adjust this value to position the text horizontally
                          child: SizedBox(
                            width:
                                120, // Adjust this value according to your container width
                            child: Center(
                              child: Text(
                                'Add Update',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 10),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => UserManagement(token: widget.token,)),
                      );
                    },
                    child: Stack(
                      children: [
                        Container(
                          width: 180, // Nouvelle largeur de l'image
                          height: 300, // Nouvelle hauteur de l'image
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.0),
                            color: const Color.fromRGBO(51, 81, 69, 1),
                          ),
                        ),
                        Positioned(
                          top: 40,
                          left: 35,
                          child: Image.asset(
                            'lib/images/user.png',
                            width: 120, // Nouvelle largeur de l'image
                            height: 130, // Nouvelle hauteur de l'image
                            fit: BoxFit.cover,
                          ),
                        ),
                        const Positioned(
                          top: 220,
                          left:
                              30, // Adjust this value to position the text horizontally
                          child: SizedBox(
                            width:
                                120, // Adjust this value according to your container width
                            child: Center(
                              child: Text(
                                'User Management',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
