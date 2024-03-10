// ignore_for_file: unused_field, unused_local_variable, library_private_types_in_public_api, avoid_print, unused_element, use_build_context_synchronously

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/login_page.dart';
import 'package:flutter_application_1/components/my_textfield.dart';
import 'package:flutter_application_1/components/square_tile.dart';
import 'package:http/http.dart' as http;

class SignUp extends StatefulWidget {
 const SignUp({Key? key}) : super(key: key);

 @override
 _SignUpState createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
 final _formKey = GlobalKey<FormState>();
 late TextEditingController _usernameController;
 late TextEditingController _emailController;
 late TextEditingController _passwordController;
 late TextEditingController _rePasswordController;

 @override
 void initState() {
    super.initState();
    _usernameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _rePasswordController = TextEditingController();
 }

 void registerUser() async {
    var regBody = {
      "username": _usernameController.text,
      "email": _emailController.text,
      "password": _passwordController.text,
    };
    try {
      var response = await http.post(
        Uri.parse('http://192.168.8.103:3000/registration'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(regBody),
      );
      // Handle success response
    } catch (error) {
      // Handle error
      print("Error: $error");
    }
 }

 @override
 Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            double width = constraints.maxWidth;
            double height = constraints.maxHeight;

            return SingleChildScrollView(
              child: Center(
                child: Form(
                 key: _formKey,
                 child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(width * 0.05),
                        child: const Text(
                          'Sign up',
                        ),
                      ),
                      const SizedBox(height: 70),
                      MyTextField(
                        controller: _usernameController,
                        hintText: 'Username',
                        obscureText: false,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your username';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 30),
                      MyTextField(
                        controller: _emailController,
                        hintText: 'Email address or phone number',
                        obscureText: false,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email address or your phone number';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 30),
                      MyTextField(
                        controller: _passwordController,
                        hintText: 'Password',
                        obscureText: false,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          if (value.length < 8) {
                            return 'Password must be at least 8 characters long';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 30),
                      MyTextField(
                        controller: _rePasswordController,
                        hintText: 'Re-Password',
                        obscureText: false,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please Re-enter your password';
                          }
                          if (value != _passwordController.text) {
                            return 'Passwords do not match';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 30),
                      ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            // Perform sign up logic here
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginPage(),
                              ),
                            );
                            registerUser();
                          }
                        },
                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all<Color>(
                            const Color.fromRGBO(255, 205, 41, 1),
                          ),
                          minimumSize: MaterialStateProperty.all<Size>(
                            const Size(350, 70),
                          ),
                          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(0),
                            ),
                          ),
                        ),
                        child: Text(
                          'Sign Up',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: width * 0.1,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          SizedBox(height: height * 0.1),
                          MyTextField(
                            controller: _emailController,
                            hintText: 'Email address or phone number',
                            obscureText: false,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your email or phone number';
                              }
                              return null;
                            },
                          ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 25.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Divider(
                            thickness: 1.5,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          '   OR   ',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            thickness: 1.5,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Already have an account?',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginPage(),
                            ),
                          );
                        },
                        child: Text(
                          'Log In',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,

                          ),
                          SizedBox(height: height * 0.05),
                          MyTextField(
                            controller: _passwordController,
                            hintText: 'Password',
                            obscureText: true,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your password';
                              }
                              if (value.length < 8) {
                                return 'Password must be at least 8 characters long';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: height * 0.05),
                          MyTextField(
                            controller: _rePasswordController,
                            hintText: 'Re-Password',
                            obscureText: true,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please Re-enter your password';
                              }
                              if (value != _passwordController.text) {
                                return 'Passwords do not match';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: height * 0.05),
                          ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                // Perform sign up logic here
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => LoginPage(),
                                  ),
                                );
                                registerUser();
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor:  const Color.fromRGBO(255, 205, 41, 1),
                              minimumSize: Size(width * 0.9, height * 0.08),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(0),
                              ),
                            ),
                            child: Text(
                              'Sign Up',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: width * 0.05,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: height * 0.05),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.1),
                        child: Row(
                          children: [
                            const Expanded(
                              child: Divider(
                                thickness: 1.5,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              '   OR   ',
                              style: TextStyle(
                                fontSize: width * 0.04,
                                color: Colors.white,
                              ),
                            ),
                            const Expanded(
                              child: Divider(
                                thickness: 1.5,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: height * 0.05),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            SquareTile(imagePath: 'lib/images/facebook.png'),
                            SquareTile(imagePath: 'lib/images/google.png'),
                            SquareTile(imagePath: 'lib/images/instagram.png'),
                          ],
                        ),
                      ),
                      SizedBox(height: height * 0.02),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Already have an account?',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: width * 0.035,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginPage(),
                                ),
                              );
                            },
                            child: Text(
                              'Log In',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: width * 0.035,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                    ]
                ),
              ),
              ),
            );
          },
        ),
      ),
    );
  }
}
