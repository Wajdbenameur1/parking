// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final Function()? onTop;
  const MyButton({super.key, 
  this.onTop
  }
  );
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      margin: EdgeInsets.symmetric(horizontal: 25),
      decoration: BoxDecoration(
          color: Color.fromRGBO(255, 205, 41, 1),
          borderRadius: BorderRadius.circular(8)),
      child: Center(
        child: Text(
          'Log in',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
