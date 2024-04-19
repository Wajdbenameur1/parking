// ignore_for_file: prefer_const_constructors

import 'package:admiin/InfoSuper.dart';
import 'package:admiin/config.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class VerifyFreeLicensePage extends StatefulWidget {
  final String userId;
    const VerifyFreeLicensePage({Key? key, required this.userId,})
      : super(key: key);

  @override
  State<VerifyFreeLicensePage> createState() => _VerifyFreeLicensePageState();
  
}

class _VerifyFreeLicensePageState extends State<VerifyFreeLicensePage> {
  List<Map<String, dynamic>> licenses = [];

  @override
  void initState() {
    super.initState();
    fetchLicenses();
  }

  Future<void> fetchLicenses() async {
    final response =
        await http.get(Uri.parse('${localhost}license/getlicensesS'));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      setState(() {
        licenses = List<Map<String, dynamic>>.from(data);
      });
    } else {
      throw Exception('Failed to load licenses');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        centerTitle: true,
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        toolbarHeight: 70,
        shape: const UnderlineInputBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(10.0)),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 40),
          const Row(
            children: [
              SizedBox(width: 145),
              Text(
                'Hello Supervisor',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: licenses.map((license) {
                  return Container(
                    width: 250,
                    height: 600,
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(51, 81, 69, 1),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Stack(
                      children: [
                        Column(
                          children: [
                            const SizedBox(height: 20),
                            Row(
                              children: [
                                const SizedBox(width: 90),
                                Flexible(
                                  child: Text(
                                    "${license['name']}",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 50),
                            Row(
                              children: [
                                const SizedBox(width: 10),
                                const Icon(
                                  Icons.category,
                                  color: Colors.yellow,
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  "Type: ${license['type']}",
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 16),
                                ),
                              ],
                            ),
                            const SizedBox(height: 30),
                            Row(
                              children: [
                                const SizedBox(width: 10),
                                const Icon(
                                  Icons.person,
                                  color: Colors.yellow,
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  "User: ${license['user']}",
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 16),
                                ),
                              ],
                            ),
                            const SizedBox(height: 30),
                            Row(
                              children: [
                                const SizedBox(width: 10),
                                const Icon(
                                  Icons.attach_money,
                                  color: Colors.yellow,
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  "Price: ${license['price']}",
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 16),
                                ),
                              ],
                            ),
                            const SizedBox(height: 30),
                            Row(
                              children: [
                                const SizedBox(width: 10),
                                const Icon(
                                  Icons.calendar_today,
                                  color: Colors.yellow,
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  "Period: ${license['period']}",
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 16),
                                ),
                              ],
                            ),
                            const SizedBox(height: 30),
                            Row(
                              children: [
                                const SizedBox(width: 10),
                                const Icon(
                                  Icons.description,
                                  color: Colors.yellow,
                                ),
                                const SizedBox(width: 10),
                                Flexible(
                                  child: Text(
                                    "Description: ${license['description']}",
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 16),
                                  ),
                                ),
                                const SizedBox(
                                  width: 20,
                                )
                              ],
                            ),
                            SizedBox(height: 100),
                          ],
                        ),
                        Positioned(
                          bottom: 10,
                          left: 0,
                          right: 0,
                          child: Center(
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => InfoSuper(userId: widget.userId,)));
                                // Action à effectuer lors du clic sur le bouton
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors
                                    .yellow, // Changer la couleur du bouton
                              ),
                              child: const Text(
                                'SUBSCRIBE NOW',
                                style: TextStyle(
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
