// ignore_for_file: unnecessary_null_comparison, avoid_print

import 'package:flutter/material.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class Homepage extends StatefulWidget {
  final String token; // Spécifiez le type de la variable token
  const Homepage({Key? key, required this.token}) : super(key: key); // Ajoutez le type de la variable key
  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  String email="";

  @override
void initState() {
  super.initState();
  if (widget.token != null) {
    Map<String, dynamic>? jwtDecodedToken = JwtDecoder.decode(widget.token);
    if (jwtDecodedToken != null && jwtDecodedToken.containsKey('email')) {
      email = jwtDecodedToken['email'];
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
      body: Center(
        child: Text(
          'Bonjour, $email', // Affichez l'email de l'utilisateur ou un message par défaut
          style: const TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
    );
  }
}
