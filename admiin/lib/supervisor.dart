// ignore_for_file: prefer_const_constructors, avoid_print

import 'dart:convert';
import 'package:admiin/add_supervior_page.dart';
import 'package:admiin/config.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SupervisorPage extends StatefulWidget {
  const SupervisorPage({Key? key});

  @override
  _SupervisorPageState createState() => _SupervisorPageState();
}

class _SupervisorPageState extends State<SupervisorPage> {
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

  Future<void> deleteSupervisor(String id) async {
    final response = await http.delete(
      Uri.parse('${localhost}admins/supervisor/delete/$id'),
      headers: {'Authorization': 'Bearer ${await getToken()}'},
    );
    if (response.statusCode == 200) {
      setState(() {
        supervisors.removeWhere((supervisor) => supervisor['_id'] == id);
      });
    } else {
      print('Failed to delete supervisor: ${response.statusCode}');
    }
  }

  void navigateToAddSupervisorPage(BuildContext context) async {
    final bool? result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddSupervisorPage(
          onSuccess: () {
            // This callback is called when the supervisor is added successfully
            // You can perform any additional actions here if needed
          },
        ),
      ),
    );
    if (result == true) {
      fetchData(); // Refresh the data if the operation was successful
    }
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
            buildDataTableWithTitle(
              'Supervisors',
              supervisors,
              navigateToAddSupervisorPage,
              deleteSupervisor,
            ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(16.0),
        child: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AddSupervisorPage()),
            );
          },
          backgroundColor: const Color.fromRGBO(255, 205, 41, 1),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  Widget buildDataTableWithTitle(
    String title,
    List<Map<String, dynamic>> dataList,
    void Function(BuildContext) onAddPressed,
    void Function(String) onDeletePressed,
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
              DataColumn(
                label: Text(
                  'Actions',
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
                  DataCell(
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => onDeletePressed(data['_id']),
                      color: Colors.white,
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
