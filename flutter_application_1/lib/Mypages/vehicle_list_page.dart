// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/config.dart';
import 'package:flutter_application_1/network_utils.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class VehicleList extends StatefulWidget {
  final String userId;
  const VehicleList({Key? key, required this.userId}) : super(key: key);

  @override
  State<VehicleList> createState() => _VehicleListPageState();
}

class _VehicleListPageState extends State<VehicleList> {
  List<Map<String, dynamic>> vehicles = [];
  String? userId;

  @override
  void initState() {
    super.initState();
    fetchUserVehicles();
  }

  Future<void> fetchUserVehicles() async {
    try {
      final localIpAddress = await getLocalIpAddress();

      /*  final response = await http.get(
        Uri.parse('http://$localIpAddress:3000/get-vehicle?userId=${widget.userId}'),
        headers: {"Content-Type": "application/json"},
      );*/
      final response = await http.get(
        Uri.parse('${localhost}get-vehicle?userId=${widget.userId}'),
        headers: {"Content-Type": "application/json"},
      );
      if (response.statusCode == 200) {
        setState(() {
          vehicles = List<Map<String, dynamic>>.from(
              json.decode(response.body)['vehicles']);
        });
      } else {
        print('Failed to load vehicles: ${response.statusCode}');
      }
    } catch (error) {
      print('Failed to load vehicles: $error');
    }
  }

  Future<void> deleteVehicle(String num) async {
    try {
      final response = await http.delete(
        Uri.parse(
            '${localhost}delete-vehicle?userId=${widget.userId}&num=$num'),
        headers: {"Content-Type": "application/json"},
      );
      if (response.statusCode == 200) {
        fetchUserVehicles();
      } else {
        print('Failed to delete vehicle: ${response.statusCode}');
      }
    } catch (error) {
      print('Failed to delete vehicle: $error');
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
          'Vehicle List',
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
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 50),
              for (var vehicle in vehicles) ...[
                buildVehicleContainer(vehicle),
                const SizedBox(
                    height:
                        20), // Ajouter un espace de 20 pixels entre les conteneurs
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget buildVehicleContainer(Map<String, dynamic> vehicle) {
    return GestureDetector(
      onTap: () {
        _showDeleteDialog(vehicle['num']);
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 400,
            height: 90,
            decoration: BoxDecoration(
              color: const Color.fromRGBO(51, 81, 69, 1),
              borderRadius: BorderRadius.circular(8.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  spreadRadius: 1,
                  blurRadius: 3,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                const SizedBox(
                  width: 20,
                ),
                Image.asset(
                  getVehicleImage(vehicle['type']),
                  width: 100,
                  height: 100,
                ),
                const SizedBox(width: 1),
                Expanded(
                  child: Center(
                    child: Text(
                      vehicle['num'].toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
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

  Future<void> _showDeleteDialog(String num) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Vehicle'),
          content: Text(
              'Are you sure you want to delete the vehicle with number $num?'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                deleteVehicle(num);
                Navigator.of(context).pop();
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  String getVehicleImage(String? type) {
    switch (type) {
      case 'Car':
        return 'lib/images/karehba.png';
      case 'Truck':
        return 'lib/images/kamyoun.png';
      case 'Motorcycle':
        return 'lib/images/moto.png';
      default:
        return '';
    }
  }
}
