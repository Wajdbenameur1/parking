// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final Function()? onPressed;
  final String text;


  const MyButton({
    Key? key,
    required this.text, 
    this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      
      child: Container(
        padding: const EdgeInsets.all(20),
        margin: const EdgeInsets.symmetric(horizontal: 25),
        decoration: BoxDecoration(
          color:  Color.fromRGBO(255, 205, 41, 1) ,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            text,
            style:  TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              //ignore: invalid_constant_value
            ),
          ),
        ),
      ),
    );
  }
}
