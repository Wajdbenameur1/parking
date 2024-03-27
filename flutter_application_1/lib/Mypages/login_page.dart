// ignore_for_file: use_key_in_widget_constructors, prefer_const_constructors, prefer_const_literals_to_create_immutables, use_build_context_synchronously, unused_local_variable

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/forgetpss_page.dart';
import 'package:flutter_application_1/Mypages/home_page.dart';
import 'package:flutter_application_1/Mypages/signup_page.dart';
import 'package:flutter_application_1/components/my_textfield.dart';
import 'package:flutter_application_1/components/square_tile.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  late SharedPreferences prefs;

  late bool _checking;

  @override
  void initState() {
    super.initState();
    initSharedPref();
  }

  void initSharedPref() async {
    prefs = await SharedPreferences.getInstance();
  }

  void _login() async {
    final LoginResult result =
        await FacebookAuth.instance.login(permissions: ['email']);
    if (result.status == LoginStatus.success) {
      final AccessToken accessToken = result.accessToken!;
      final userData = await FacebookAuth.instance.getUserData();
      // Vérifiez si l'utilisateur est déjà enregistré
      var response = await http.get(
        Uri.parse('http://192.168.1.7:3000/user/${userData['email']}'),
      );
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        var myToken = jsonResponse['token'];
        prefs.setString("token", myToken);
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => HomePage(token: myToken)));
      } else if (response.statusCode == 404) {
        // L'utilisateur n'est pas enregistré, enregistrez-le
        register(userData);
      } else {
        // Gérez d'autres cas d'erreur
      }
    } else {
      // ignore: avoid_print
      print(result.status);
      // ignore: avoid_print
      print(result.message);
    }
    setState(() {
      _checking = false;
    });
  }

  // ignore: unused_element
  void _logOut() async {
    await FacebookAuth.instance.logOut();
    setState(() {});
  }

  void register(Map<String, dynamic> userData) async {
    var regBody = {
      "email": userData['email'],
    };
    try {
      var response = await http.post(
        Uri.parse('http:192.168.1.7:3000/registration/facebook'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(regBody),
      );
      // Gérez la réponse réussie
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        var myToken = jsonResponse['token'];
        // Redirigez l'utilisateur vers la page de connexion
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => HomePage(token: myToken),
          ),
        );
      } else {
        // Gérez l'échec de l'enregistrement
      }
    } catch (error) {
      // Gérez l'erreur
      // ignore: avoid_print
      print("Error: $error");
    }
  }

  void loginUser() async {
    var reqBody = {
      "email": emailController.text,
      "password": passwordController.text,
    };
    var response = await http.post(Uri.parse('http://192.168.1.7:3000/login'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(reqBody));

    // ignore: unnecessary_null_comparison
    if (response.body != null) {
      // Vérifie si la réponse n'est pas null
      var jsonResponse = jsonDecode(response.body);
      if (jsonResponse['status'] != null && jsonResponse['status']) {
        // Vérifie si la clé 'status' existe et a une valeur booléenne true
        var myToken = jsonResponse['token'];
        prefs.setString("token", myToken);
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => HomePage(token: myToken)));
      } else {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text("Error"),
              content: Text("No response from server."),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text("OK"),
                ),
              ],
            );
          },
        );
      }
    }
  }

      @override
      Widget build(BuildContext context) {
        return Scaffold(
          backgroundColor: Color.fromRGBO(30, 53, 47, 1),
          body: SafeArea(
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      height: 50,
                    ),
                    //text login
                    Center(
                      child: Text(
                        'Log in',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 90,
                    ),
                    //Email
                    MyTextField(
                      controller: emailController,
                      hintText: 'Email adresse or phone number',
                      obscureText: false,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please Enter Your Email adresse';
                        }
                        return null;
                      },
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    // password
                    MyTextField(
                      controller: passwordController,
                      hintText: 'Password',
                      obscureText: true,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please Enter your password';
                        }
                        return null;
                      },
                    ),
                    SizedBox(
                      height: 16,
                    ),
                    // forgot password
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => Forgetpss()),
                              );
                            },
                            child: Text(
                              'Forgot Password?',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 40,
                    ),
                    //log in button
                    ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          // Perform sign up logic her
                          loginUser();
                        }
                      },
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all<Color>(
                          const Color.fromRGBO(255, 205, 41, 1),
                        ),
                        minimumSize: MaterialStateProperty.all<Size>(
                          const Size(350, 70), // Taille du bouton
                        ),
                        shape:
                            MaterialStateProperty.all<RoundedRectangleBorder>(
                          RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(0), // Rayon des coins
                          ),
                        ),
                      ),
                      child: const Text(
                        'Login',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          //ignore: invalid_constant_value
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 25,
                    ),
                    //ligne
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: Divider(
                              thickness: 1.3,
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
                              thickness: 1.3,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 40,
                    ),
                    // social media button
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton(
                            onPressed: () {},
                            child: const SquareTile(
                              imagePath: 'lib/images/facebook.png',
                            ),
                          ),
                          const SquareTile(imagePath: 'lib/images/google.png'),
                          const SquareTile(
                              imagePath: 'lib/images/instagram.png'),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "You don't have an account?",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => SignUp()),
                            );
                          },
                          child: Text(
                            ' Sign Up',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }
    }
  
