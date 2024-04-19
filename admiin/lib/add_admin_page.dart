// ignore_for_file: use_build_context_synchronously, prefer_const_constructors

import 'dart:convert';
import 'package:admiin/admin.dart';
import 'package:admiin/config.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AddAdminPage extends StatefulWidget {
  final void Function()? onSuccess; // Define the onSuccess callback

  const AddAdminPage({super.key, this.onSuccess});

  @override
  // ignore: library_private_types_in_public_api
  _AddAdminPageState createState() => _AddAdminPageState();
}

class _AddAdminPageState extends State<AddAdminPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  Future<bool> _addAdmin() async {
    final String email = _emailController.text;
    final String password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      // Show error message if any field is empty
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email and password are required.')),
      );
      return false; // Return false if the operation failed
    }

    final Map<String, dynamic> adminData = {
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

      if (response.statusCode == 201) {
        // Admin added successfully
        if (widget.onSuccess != null) {
          widget.onSuccess!(); // Invoke the onSuccess callback if provided
        }
        // Navigate back to previous page and return true to indicate success
        Navigator.pop(context, true);
        return true; // Return true to indicate success
      } else {
        // Show error message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to add admin.')),
        );
        return false; // Return false to indicate failure
      }
    } catch (e) {
      // Handle network or server errors
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Network error.')),
      );
      return false; // Return false to indicate failure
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
              decoration: InputDecoration(
                labelText: 'Email',
                labelStyle:
                    TextStyle(color: Colors.white), // Set hint text color
                enabledBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.white), // Set line color
                ),
                focusedBorder: const UnderlineInputBorder(
                  borderSide:
                      BorderSide(color: Colors.white), // Set focused line color
                ),
              ),
            ),
            const SizedBox(height: 16.0),
            TextField(
              controller: _passwordController,
              decoration: InputDecoration(
                labelText: 'Password',
                labelStyle:
                    TextStyle(color: Colors.white), // Set hint text color
                enabledBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.white), // Set line color
                ),
                focusedBorder: const UnderlineInputBorder(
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
                onPressed: () {
                  _addAdmin();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AddAdmin(),
                    ),
                  );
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
