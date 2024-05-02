// ignore_for_file: avoid_print

import 'package:admiin/adminsee.dart';
import 'package:admiin/chat.dart';
import 'package:admiin/dashboard.dart';
import 'package:admiin/supervisora.dart';
import 'package:flutter/material.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class HomeaPage extends StatefulWidget {
  final dynamic token;
  const HomeaPage({Key? key, required this.token}) : super(key: key);

  @override
  State<HomeaPage> createState() => _HomeaPageState();
}

class _HomeaPageState extends State<HomeaPage> {
    late String userId;
      @override
  void initState() {
    super.initState();
    if (widget.token != null) {
      Map<String, dynamic>? jwtDecodedToken = JwtDecoder.decode(widget.token);
      if (jwtDecodedToken != null && jwtDecodedToken.containsKey('email')) {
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
                            builder: (context) => SupervisoraPage(token: widget.token,)),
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
                        MaterialPageRoute(builder: (context) =>  Dashboard(token:widget.token)),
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
                            'lib/images/Dashboard.png',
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
                                'Dashboard',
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
                        MaterialPageRoute(builder: (context) => ChatPageAdmin()),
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
                          top: 50,
                          left: 30,
                          child: Image.asset(
                            'lib/images/chat.png',
                            width: 110, // Nouvelle largeur de l'image
                            height: 110, // Nouvelle hauteur de l'image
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
                                'Chat',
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
                            builder: (context) => AddAdmina(token: widget.token,)),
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
                            'lib/images/administrator.png',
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
                                'Admin Management',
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