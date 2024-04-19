// ignore_for_file: library_private_types_in_public_api, camel_case_types, use_build_context_synchronously

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/config.dart';
import 'package:flutter_application_1/Mypages/login_page.dart';
import 'package:flutter_application_1/components/my_textfield.dart';
import 'package:flutter_application_1/network_utils.dart';
import 'package:http/http.dart' as http;

class Forgetpss extends StatefulWidget {
  const Forgetpss({Key? key}) : super(key: key);

  @override
  _forgotPasswordpageState createState() => _forgotPasswordpageState();
}

class _forgotPasswordpageState extends State<Forgetpss> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController newpasswordController = TextEditingController();

  void submit() async {
    if (!_formKey.currentState!.validate()) {
      return; // Ne soumettez pas le formulaire si la validation échoue
    }

    var data = {
      'email': emailController.text,
      'newPassword': newpasswordController.text,
    };
    /*final localIpAddress = await getLocalIpAddress();
    final apiUrl = 'http://$localIpAddress:3000/reset-password';*/
    final apiUrl = '${localhost}reset-password';
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(data),
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Password changed successfully'),
          ),
        );
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => LoginPage(),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Error changing password'),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Network error: $e'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
      ),
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(children: [
              const SizedBox(
                height: 50,
              ),
              const Center(
                child: Text(
                  'Forget password',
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
              const SizedBox(
                height: 30,
              ),
              MyTextField(
                controller: newpasswordController,
                hintText: 'New password',
                obscureText: false,
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Please Enter your new password';
                  }
                  if (value.length < 8) {
                    return 'Password must be at least 8 characters long';
                  }
                  return null;
                },
              ),
              const SizedBox(
                height: 40,
              ),
              ElevatedButton(
                onPressed: submit,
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
                child: const Text(
                  'Validate',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    newpasswordController.dispose();
    super.dispose();
  }
}
