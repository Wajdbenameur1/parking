// ignore_for_file: use_key_in_widget_constructors, prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_application_1/components/my_textfield.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({Key? key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color.fromRGBO(30, 53, 47, 1) ,
      body: SafeArea(child: Column(
      children: [
        SizedBox(height:90,),
        Center(
          child: 
          Text('Log in',
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.bold,
            
          ),
          ),
        ),
        SizedBox(height: 50,),
        MyTextField(),
        SizedBox(height: 30,),
        MyTextField(),
      ],
      
      ),
      ),
    );
    }
}