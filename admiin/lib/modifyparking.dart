import 'package:flutter/material.dart';

class ModifyParking extends StatefulWidget {
  const ModifyParking({Key? key}) : super(key: key);

  @override
  State<ModifyParking> createState() => _ModifyParkingState();
}

class _ModifyParkingState extends State<ModifyParking> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
        appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        centerTitle: true,
        title: const Text(
          'Terms & Conditions',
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
