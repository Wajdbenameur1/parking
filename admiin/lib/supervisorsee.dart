// ignore_for_file: prefer_const_constructors

import 'dart:convert';
import 'package:admiin/config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class SupervisorSeePage extends StatefulWidget {
  const SupervisorSeePage({Key? key});

  @override
  _SupervisorSeePageState createState() => _SupervisorSeePageState();
}

class _SupervisorSeePageState extends State<SupervisorSeePage> {
  List<Map<String, dynamic>> supervisors = [];

  @override
  void initState() {
    super.initState();
    fetchData();
  }

   Future<void> fetchData() async {
    final supervisorResponse = await http.get(
      Uri.parse('${localhost}admins/supervisor/list'),
      headers: {'Authorization': 'Bearer ${await getToken()}'},
    );
    if (supervisorResponse.statusCode == 200) {
      final List<dynamic> supervisorData = jsonDecode(supervisorResponse.body);
      setState(() {
        supervisors = List<Map<String, dynamic>>.from(supervisorData);
      });
    } else {
      print('Failed to fetch supervisors: ${supervisorResponse.statusCode}');
    }
  }

  Future<String?> getToken() async {
    const storage = FlutterSecureStorage();
    return storage.read(key: 'token');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        title: const Text(
          'Supervisor Page',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            buildDataTableWithTitle('Supervisors', supervisors),
          ],
        ),
      ),
    );
  }

  Widget buildDataTableWithTitle(
    String title,
    List<Map<String, dynamic>> dataList,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
        SingleChildScrollView(
          // Wrap the DataTable with SingleChildScrollView
          scrollDirection: Axis.horizontal,
          child: DataTable(
            columns: const [
              DataColumn(
                label: Text(
                  'ID',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              DataColumn(
                label: Text(
                  'Email',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
            rows: dataList.map((data) {
              final id = data['_id'] as String;
              final truncatedId = id.substring(id.length - 3); // Extract last 3 digits
              return DataRow(
                cells: [
                  DataCell(
                    Text(
                      truncatedId,
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  DataCell(
                    Text(
                      data['email'],
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
