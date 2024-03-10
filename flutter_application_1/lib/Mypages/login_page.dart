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
  // ignore: library_private_types_in_public_api
  _LoginPageState createState() => _LoginPageState();
}


class _LoginPageState extends State<LoginPage> {

  final _formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  late SharedPreferences prefs;

  // ignore: unused_field
  bool _checking = true;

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
       Uri.parse('http://192.168.8.103:3000/user/${userData['email']}'),
    );
    if (response.statusCode == 200) {
      var jsonResponse = jsonDecode(response.body);
      var myToken = jsonResponse['token'];
      prefs.setString("token", myToken);
      Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage(token: myToken)));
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
      "email":userData['email'],
      
    };
    try {
    var response = await http.post(
      Uri.parse('http:192.168.137.218:3000/registration/facebook'),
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
          
          builder: (context) => HomePage(token:myToken),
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
    var response = await http.post(

      Uri.parse('http://192.168.8.103:3000/login'),

      headers: {"Content-Type": "application/json"},
      body: jsonEncode(reqBody),
    );
    
  // ignore: unnecessary_null_comparison
  if (response.body != null) { // Vérifie si la réponse n'est pas null
    var jsonResponse = jsonDecode(response.body);
    if (jsonResponse['status'] != null && jsonResponse['status']) { // Vérifie si la clé 'status' existe et a une valeur booléenne true
      var myToken = jsonResponse['token'];
      prefs.setString("token", myToken);
      // ignore: use_build_context_synchronously
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => HomePage(token: myToken),
        ),
      );
    } else {
      // ignore: avoid_print
      print('Something went wrong');
    }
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
                SizedBox(height: MediaQuery.of(context).size.height * 0.08),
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
                SizedBox(height: MediaQuery.of(context).size.height * 0.09),
                MyTextField(
                  controller: emailController,
                  hintText: 'Email address or phone number',
                  obscureText: false,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please enter Your Email address';
                    }
                    return null;
                  },
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.04),
                MyTextField(
                  controller: passwordController,
                  hintText: 'Password',
                  obscureText: true,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please enter your password';
                    }
                    return null;
                  },
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.025),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Forgetpss()),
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
                SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      loginUser();
                    }
                  },
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all<Color>(
                      const Color.fromRGBO(255, 205, 41, 1),
                    ),
                    minimumSize: MaterialStateProperty.all<Size>(
                      Size(
                        MediaQuery.of(context).size.width * 0.9,
                        MediaQuery.of(context).size.height * 0.075,
                      ),
                    ),
                    shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(0),
                      ),
                    ),
                  ),
                  child: const Text(
                    'Login',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.025),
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
                SizedBox(height: MediaQuery.of(context).size.height * 0.04),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    SquareTile(imagePath: 'lib/images/facebook.png'),
                    SizedBox(width: 30),
                    SquareTile(imagePath: 'lib/images/google.png'),
                    SizedBox(width: 30),
                    SquareTile(imagePath: 'lib/images/instagram.png'),
                  ],
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.02),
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
