import 'dart:convert';
import 'package:admiin/config.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Updatepage extends StatefulWidget {
  const Updatepage({Key? key}) : super(key: key);

  @override
  State<Updatepage> createState() => _UpdatepageState();
}

class _UpdatepageState extends State<Updatepage> {
  int userCount = 0;
  int supervisorCount = 0;
  int adminCount = 0;
  int parkingCount = 0;

  @override
  void initState() {
    super.initState();
    fetchUserCount();
    fetchSupervisorCount();
    fetchAdminCount();
    fetchParkingCount();
  }

  Future<void> fetchUserCount() async {
    try {
      final response = await http.get(Uri.parse('${localhost}user/count'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          userCount = data['userCount'];
        });
      } else {
        throw Exception('Failed to load user count');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> fetchSupervisorCount() async {
    try {
      final response = await http.get(Uri.parse('${localhost}admins/count'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          supervisorCount = data['supervisorCount'];
        });
      } else {
        throw Exception('Failed to load supervisor count');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> fetchAdminCount() async {
    try {
      final response =
          await http.get(Uri.parse('${localhost}admins/admin/count'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          adminCount = data['AdminCount'];
        });
      } else {
        throw Exception('Failed to load supervisor count');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> fetchParkingCount() async {
    try {
      final response = await http.get(Uri.parse('${localhost}parking/count'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          parkingCount = data['parkingCount'];
        });
      } else {
        throw Exception('Failed to load supervisor count');
      }
    } catch (e) {
      print('Error: $e');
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
          'Dashboard',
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
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 70),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildItem('lib/images/usern.png', 'User Number',
                      userCount.toString()),
                  _buildItem('lib/images/manager.png', 'Supervisor Number',
                      supervisorCount.toString()),
                ],
              ),
              const SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildItem('lib/images/adminn.png', 'Admin Number',
                      adminCount.toString()),
                  _buildItem('lib/images/parkingn.png', 'Parking Number', parkingCount.toString()),
                ],
              ),
              const SizedBox(height: 50),
              Row(
                children: [
                  SizedBox(
                    width: 120,
                  ),
                  _buildItem('lib/images/business.png', 'Annual Income', ''),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildItem(String imagePath, String text, String count) {
    return Stack(
      children: [
        Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.0),
            color: const Color.fromRGBO(51, 81, 69, 1),
          ),
        ),
        Positioned(
          top: 20,
          left: 55,
          child: Image.asset(
            imagePath,
            width: 40,
            height: 40,
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          top: 60,
          left: 8,
          child: SizedBox(
            width: 140,
            child: Center(
              child: Column(
                children: [
                  Text(
                    text,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    count,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
