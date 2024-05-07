// ignore_for_file: use_build_context_synchronously, prefer_const_constructors

import 'dart:convert';
import 'package:admiin/adminsuper.dart';
import 'package:admiin/config.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:jwt_decode/jwt_decode.dart';

class AddAdminPage extends StatefulWidget {
  final void Function()? onSuccess;
  final dynamic token;
  // Define the onSuccess callback

  const AddAdminPage({super.key, this.onSuccess, required this.token});

  @override
  // ignore: library_private_types_in_public_api
  _AddAdminPageState createState() => _AddAdminPageState();
}

class _AddAdminPageState extends State<AddAdminPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  late String userId;


  @override
  void initState() {
    super.initState();
    // Decode the token and extract the user ID
    Map<String, dynamic> decodedToken = Jwt.parseJwt(widget.token);
    userId = decodedToken['_id'];
    print('${userId}');
  }

  Future<bool> _addAdmin() async {
    final String email = _emailController.text;
    final String password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email and password are required.')),
      );
      return false;
    }

    final Map<String, dynamic> adminData = {
      'userId': userId,
      'email': email,
      'password': password,
    };

    final Uri uri = Uri.parse('${localhost}admins/admin/add');

    try {
      final http.Response response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(adminData),
      );

      print('admin data : $adminData');

      if (response.statusCode == 201) {
        await _sendEmail(email, password);
        if (widget.onSuccess != null) {
          widget.onSuccess!();
        }
        Navigator.pop(context, true);
        return true;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to add admin.')),
        );
        return false;
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Network error.')),
      );
      return false;
    }
  }
  Future<void> _sendEmail(String email, String password) async {
  final Uri uri = Uri.parse('${localhost}send-email');
  final Map<String, dynamic> emailData = {
    'email': email,
    'password': password,
  };

  try {
    final http.Response response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: json.encode(emailData),
    );

    if (response.statusCode == 200) {
      print('Email sent successfully');
      
    } else {
      print('Failed to send email');
      print(response.body);
    }
  } catch (e) {
    print('Network error: $e');
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        title: const Text(
          'Add Admin',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                labelStyle:
                    TextStyle(color: Colors.white), // Set hint text color
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.white), // Set line color
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide:
                      BorderSide(color: Colors.white), // Set focused line color
                ),
              ),
            ),
            const SizedBox(height: 16.0),
            TextField(
              controller: _passwordController,
              decoration: const InputDecoration(
                labelText: 'Password',
                labelStyle:
                    TextStyle(color: Colors.white), // Set hint text color
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.white), // Set line color
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide:
                      BorderSide(color: Colors.white), // Set focused line color
                ),
              ),
              obscureText: true,
            ),
            const SizedBox(height: 16.0),
            Positioned(
              bottom: 20,
              right: 20,
              child: ElevatedButton(
                onPressed: () async {
                  final success = await _addAdmin();
                  if (success) {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: ((context) => AddAdminSuper(
                                token:
                                    widget.token)))); // Return to previous page
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromRGBO(255, 205, 41, 1),
                  minimumSize: const Size(150, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10), // Rayon du bouton
                  ),
                ),
                child: const Text(
                  'Add Admin',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
