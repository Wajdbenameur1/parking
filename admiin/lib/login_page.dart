
// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'package:admiin/components/mytext.dart';
import 'package:admiin/config.dart';

import 'package:admiin/forgetpss.dart';
import 'package:admiin/home_supervisor.dart';
import 'package:admiin/homea_page.dart';
import 'package:admiin/homesa_page.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  late SharedPreferences prefs;

  final List<String> userTypeOptions = ['Superadmin', 'Supervisor', 'Admin'];
  String selectedUserType = 'Superadmin'; // Default selected option

  @override
  void initState() {
    super.initState();
    initSharedPref();
  }

  void initSharedPref() async {
    prefs = await SharedPreferences.getInstance();
  }

  void loginUser() async {
    var reqBody = {
      "email": emailController.text,
      "password": passwordController.text,
      "userType": selectedUserType, // Include selected user type in the request body
    };
    String loginRoute;
  switch (selectedUserType) {
    case 'Superadmin':
      loginRoute = '${localhost}admins/superadmin/login';
      break;
    case 'Supervisor':
      loginRoute = '${localhost}admins/supervisor/login';
      break;
    case 'Admin':
      loginRoute ='${localhost}admins/admin/login';
      break;
    default:
      // Handle invalid user type
      return;
  }
    var response = await http.post(
    Uri.parse(loginRoute),
    headers: {"Content-Type": "application/json"},
    body: jsonEncode(reqBody),
  );
  // ignore: unnecessary_null_comparison
  if (response.body != null) { // Vérifie si la réponse n'est pas null
    var jsonResponse = jsonDecode(response.body);
    if (jsonResponse['status'] != null && jsonResponse['status']) { // Vérifie si la clé 'status' existe et a une valeur booléenne true
      var myToken = jsonResponse['token'];
      prefs.setString("token", myToken);
      switch (selectedUserType) {
        case 'Superadmin':
          Navigator.push(context, MaterialPageRoute(builder: (context) => const HomePage()));
          break;
        case 'Supervisor':
          Navigator.push(context, MaterialPageRoute(builder: (context) => const HomeSupervisorPage()));
          break;
        case 'Admin':
          Navigator.push(context, MaterialPageRoute(builder: (context) => const HomeaPage()));
          break;
        default:
          // Handle invalid user type
          break;
      }
    
    } else {
      showDialog(

        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text("Error"),
            content: const Text("Incorrect email or password."),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text("OK"),
              ),
            ],
          );
        },
      );
    }
  } else {
    showDialog(
      
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Error"),
          content: const Text("No response from server."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }

  
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(
                  height: 50,
                ),
                //text login
                const Center(
                  child: Text(
                    'Log in',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 90,
                ),
                 DropdownButtonFormField<String>(
                  value: selectedUserType,
                  onChanged: (String? newValue) {
                    if (newValue != null) {
                      setState(() {
                        selectedUserType = newValue;
                      });
                    }
                  },
                  items: userTypeOptions.map((String userType) {
                    return DropdownMenuItem<String>(
                      value: userType,
                      child: Text(userType),
                    );
                  }).toList(),
                  decoration: const InputDecoration(
                    labelText: 'User Type',
                    labelStyle: TextStyle(color: Colors.white,fontSize: 26),
                    fillColor: Colors.white,
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.white),
                    ),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.white),
                    ),
                  ),
                ),
                  const SizedBox(
                  height: 40,
                ),
                //Email
                MyText(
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
                const SizedBox(
                  height: 30,
                ),
                // password
                MyText(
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
                const SizedBox(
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
                          MaterialPageRoute(builder: (context) => const Forgetpss()),
                        );
                      },
                        child: const Text(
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
                const SizedBox(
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
                    shape: MaterialStateProperty.all<RoundedRectangleBorder>(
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
              
                  ],
                ),  
            ),
          ),
        ),
    );
  }
}