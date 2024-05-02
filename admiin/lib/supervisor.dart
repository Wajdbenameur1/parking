// ignore_for_file: prefer_const_constructors, avoid_print

import 'dart:convert';
import 'package:admiin/GestionLicense.dart';
import 'package:admiin/add_supervisor_page.dart';
import 'package:admiin/admin.dart';
import 'package:admiin/config.dart';
import 'package:admiin/homesa_page.dart';
import 'package:admiin/login_page.dart';
import 'package:admiin/update.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SupervisorPage extends StatefulWidget {
  final String token;
  const SupervisorPage({super.key, required this.token});

  @override
  // ignore: library_private_types_in_public_api
  _SupervisorPageState createState() => _SupervisorPageState();
}

class _SupervisorPageState extends State<SupervisorPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String searchQuery = '';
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
          }, token: widget.token,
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
      key: _scaffoldKey,
      drawer: Drawer(
        backgroundColor: const Color.fromRGBO(25, 57, 45, 1),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Color.fromRGBO(51, 81, 69, 1),
              ),
              child: Text(''),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: Image.asset(
                'lib/images/home.png',
                width: 30,
              ),
              title: const Text(
                'Home',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => HomePage(
                            token: widget.token,
                          )),
                );
              },
            ),
            ListTile(
              leading: Image.asset(
                'lib/images/rights.png',
                width: 30,
              ),
              title: const Text(
                'License Management',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => GestionLicense(token: widget.token,)),
                );
              },
            ),
            ListTile(
              leading: Image.asset(
                'lib/images/setting.png',
                width: 30,
              ),
              title: const Text(
                'Admin Management',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>  AddAdmin(token: widget.token,)),
                );
              },
            ),
            ListTile(
              leading: Image.asset(
                'lib/images/super.png',
                width: 30,
              ),
              title: const Text(
                'Supervisor Management',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SupervisorPage(token: widget.token,)),
                );
              },
            ),
            ListTile(
              leading: Image.asset(
                'lib/images/up.png',
                width: 25,
              ),
              title: const Text(
                'Updates',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Updatepage()),
                );
              },
            ),
            const SizedBox(height: 300),
            ListTile(
              leading: Image.asset(
                'lib/images/logout.png',
                width: 25,
              ),
              title: const Text(
                'Logout',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(
              height: 70,
            ),
            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    _scaffoldKey.currentState!.openDrawer(); // Ouvre le Drawer
                  },
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('lib/images/bar.png'),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search',
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: const Color.fromRGBO(51, 81, 69, 1),
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  isCollapsed:
                      true, // Makes the TextField height match the contentPadding
                ),
              ),
            ),
            buildDataTableWithTitle(
              '',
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
              MaterialPageRoute(
                  builder: (context) => AddSupervisorPage(token: widget.token,)),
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
              final truncatedId =
                  id.substring(id.length - 3); // Extract last 3 digits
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
