import 'dart:convert';
import 'package:admiin/add_admin_page.dart';
import 'package:admiin/config.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AddAdmin extends StatefulWidget {
  const AddAdmin({Key? key});

  @override
  _AddAdminState createState() => _AddAdminState();
}

class _AddAdminState extends State<AddAdmin> {
  List<Map<String, dynamic>> admins = [];

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    final adminResponse = await http.get(
      Uri.parse('${localhost}admins/admin/list'),
      headers: {'Authorization': 'Bearer ${await getToken()}'},
    );
    if (adminResponse.statusCode == 200) {
      final List<dynamic> adminData = jsonDecode(adminResponse.body);
      setState(() {
        admins = List<Map<String, dynamic>>.from(adminData);
      });
    } else {
      print('Failed to fetch admins: ${adminResponse.statusCode}');
    }
  }

  Future<String?> getToken() async {
    const storage = FlutterSecureStorage();
    return storage.read(key: 'token');
  }

  Future<void> deleteAdmin(String id) async {
    final response = await http.delete(
      Uri.parse('${localhost}admins/admin/delete/$id'),
      headers: {'Authorization': 'Bearer ${await getToken()}'},
    );
    if (response.statusCode == 200) {
      setState(() {
        admins.removeWhere((admin) => admin['_id'] == id);
      });
    } else {
      print('Failed to delete admin: ${response.statusCode}');
    }
  }

  void navigateToAddAdminPage(BuildContext context) async {
    final bool? result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddAdminPage(
          onSuccess: () {
            // This callback is called when the admin is added successfully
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
        title: const Text('Admin Page',style: TextStyle(color: Colors.white),
        ),
         iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  buildDataTableWithTitle(
                    'Admins',
                    admins,
                    navigateToAddAdminPage,
                    deleteAdmin,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddAdminPage()),
          );
        },
        backgroundColor: const Color.fromRGBO(255, 205, 41, 1),
        child: const Icon(Icons.add,),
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
              final String id = data['_id'];
              final String truncatedId = id.substring(id.length - 3);
              return DataRow(
                cells: [
                  DataCell(
                    Text(
                      truncatedId,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  DataCell(
                    Text(
                      data['email'],
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  DataCell(
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.white),
                      onPressed: () => onDeletePressed(data['_id']),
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
