import 'package:flutter/material.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class Homepage extends StatefulWidget {
  // ignore: prefer_typing_uninitialized_variables
  final token;
  const Homepage({super.key, @required this.token});
  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  late String email;
  @override
  void initState() {
    super.initState();
    Map<String, dynamic> jwtDecodedToken = JwtDecoder.decode(widget.token);
    email = jwtDecodedToken['email'];
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor:Color.fromRGBO(30, 53, 47, 1),
    );
  }
}
