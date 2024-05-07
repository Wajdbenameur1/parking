// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'package:admiin/config.dart';
import 'package:admiin/supervisor.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AddSupervisorPage extends StatefulWidget {
  final void Function()? onSuccess; // Define the onSuccess callback
  final String token;
  const AddSupervisorPage({super.key, this.onSuccess, required this.token});

  @override
  // ignore: library_private_types_in_public_api
  _AddSupervisorPageState createState() => _AddSupervisorPageState();
}

class _AddSupervisorPageState extends State<AddSupervisorPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  Future<void> _addSupervisor() async {
    final String email = _emailController.text.trim();
    final String password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      // Show error message if any field is empty
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email and password are required.')),
      );
      return;
    }

    final Map<String, dynamic> supervisorData = {
      'email': email,
      'password': password,
    };

    final Uri uri = Uri.parse('${localhost}admins/supervisor/add');

    try {
      final http.Response response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(supervisorData),
      );

      if (response.statusCode == 201) {
        await _sendEmail(email, password);
        if (widget.onSuccess != null) {
          widget.onSuccess!(); // Invoke the onSuccess callback if provided
        }
        // Navigate back to previous page
        Navigator.pop(context, true);
      } else {
        // Show error message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to add supervisor.')),
        );
      }
    } catch (e) {
      // Handle network or server errors
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Network error.')),
      );
    }
  }
  Future<void> _sendEmail(String email, String password) async {
  final Uri uri = Uri.parse('${localhost}send');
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
          'Add Supervisor',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          Padding(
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
                      borderSide:
                          BorderSide(color: Colors.white), // Set line color
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                          color: Colors.white), // Set focused line color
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
                      borderSide:
                          BorderSide(color: Colors.white), // Set line color
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                          color: Colors.white), // Set focused line color
                    ),
                  ),
                  obscureText: true,
                ),
                const SizedBox(height: 16.0),
                Positioned(
                  bottom: 20,
                  right: 20,
                  child: ElevatedButton(
                    onPressed: () {
                      _addSupervisor();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SupervisorPage(
                            token: widget.token,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromRGBO(255, 205, 41, 1),
                      minimumSize: const Size(150, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(10), // Rayon du bouton
                      ),
                    ),
                    child: const Text(
                      'Add Supervisor',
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
        ],
      ),
    );
  }
}
