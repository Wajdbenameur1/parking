import 'package:flutter/material.dart';

class paymentMethod extends StatefulWidget {
  const paymentMethod({Key? key}) : super(key: key);

  @override
  State<paymentMethod> createState() => _paymentMethodPageState();
}

// ignore: camel_case_types
class _paymentMethodPageState extends State<paymentMethod> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
        appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        centerTitle: true,
        title: const Text(
          'My account',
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
    );
  }
}
