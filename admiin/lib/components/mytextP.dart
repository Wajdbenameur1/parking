// ignore_for_file: sized_box_for_whitespace

import 'package:flutter/material.dart';

class MyTextP extends StatelessWidget {
 final TextEditingController? controller;
 final String hintText;
 final bool obscureText;
 final double width; // Existing width parameter
 final double height; 
  final TextInputType keyboardType;
final bool enabled;
 const MyTextP({
    super.key,
    this.controller,
    required this.hintText,
    required this.obscureText,
    required this.width,
    required this.height,
    required this.keyboardType, required this.enabled, // Make height required
 });

 @override
 Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.05),
      child: Container(
        width: width,
        child: TextFormField(
          controller: controller,
          obscureText: obscureText,
          decoration: InputDecoration(
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                color: Color.fromRGBO(51, 81, 65, 1),
              ),
              borderRadius: BorderRadius.circular(10.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                color: Color.fromRGBO(51, 81, 65, 1),
              ),
              borderRadius: BorderRadius.circular(10.0),
            ),
            fillColor: const Color.fromRGBO(51, 81, 65, 1),
            filled: true,
            hintText: hintText,
            hintStyle: TextStyle(color: Colors.grey[500]),
            contentPadding: EdgeInsets.fromLTRB(16, height, 16, 16), // Adjusted padding
          ),
          keyboardType: keyboardType,
          enabled: enabled ,
        ),
      ),
    );
 }
}