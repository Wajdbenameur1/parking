// ignore_for_file: avoid_print, use_build_context_synchronously, prefer_const_constructors
// ignore_for_file: avoid_print

import 'dart:convert';
import 'package:admiin/addlicense.dart';
import 'package:admiin/admin.dart';
import 'package:admiin/config.dart';
import 'package:admiin/homesa_page.dart';
import 'package:admiin/modifylicense.dart';
import 'package:admiin/supervisor.dart';
import 'package:admiin/update.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:admiin/login_page.dart';

class GestionLicense extends StatefulWidget {
  final String token;
  const GestionLicense({Key? key, required this.token}) : super(key: key);

  @override
  State<GestionLicense> createState() => _GestionLicenseState();
}

class _GestionLicenseState extends State<GestionLicense> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String searchQuery = '';
  List<License> _licenses = [];

  @override
  void initState() {
    super.initState();
    _fetchLicenses();
  }

  Future<void> deleteLicense(License license) async {
    try {
      print('Deleting parking with ID: ${license.id}');
      final response = await http.delete(
        Uri.parse(
            '${localhost}license/${license.id}'), // Remplacez localhost et le chemin avec votre API
        headers: {"Content-Type": "application/json"},
      );
      if (response.statusCode == 200) {
        // Suppression réussie
        setState(() {
          _licenses.remove(
              license); // Mettre à jour la liste des parkings dans l'état local
        });
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('License supprimé avec succès')));
      } else {
        print('Failed to delete parking: ${response.statusCode}');
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to delete License')));
      }
    } catch (error) {
      print('Error deleting parking: $error');
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('An error occurred while deleting License')));
    }
  }

  Future<void> _fetchLicenses() async {
    // Remplacez ceci par l'URL de votre API
    try {
      final response = await http.get(
        Uri.parse('${localhost}license/getlicenses'),
        headers: {"Content-Type": "application/json"},
      );
      if (response.statusCode == 200) {
        final List<dynamic> responseData = json.decode(response.body);
        setState(() {
          _licenses =
              responseData.map((data) => License.fromJson(data)).toList();
        });
        print('Response data: $responseData');
      } else {
        print('Failed to fetch parkings: ${response.statusCode}');
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to fetch parkings')));
      }
    } catch (error) {
      print('Error fetching parkings: $error');
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('An error occurred while fetching parkings')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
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
            const SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: DataTable(
                      dataRowHeight: 40, // Ajuster la hauteur des lignes
                      columnSpacing: 20,
                      columns: const <DataColumn>[
                        DataColumn(
                          label: Text(
                            'License',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            'Type',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            'Period',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            'User',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            '',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            '',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                      rows: _licenses
                          .map(
                            (license) => DataRow(
                              cells: <DataCell>[
                                DataCell(Text(
                                  license.name,
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 11),
                                )),
                                DataCell(Text(license.type,
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 11))),
                                DataCell(Text(license.period,
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 11))),
                                DataCell(Text(license.user,
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 11))),
                                DataCell(
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => ModifyLicense(
                                            licenseId: license.id,
                                          ),
                                        ),
                                      );
                                    },
                                    child: const Text(
                                      'Modify',
                                      style: TextStyle(
                                        color: Color.fromRGBO(255, 205, 41, 1),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                DataCell(
                                  GestureDetector(
                                    onTap: () {
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return AlertDialog(
                                            title: const Text("Confirmation"),
                                            content: const Text(
                                                "Are you sure you want to delete this parking?"),
                                            actions: [
                                              TextButton(
                                                onPressed: () {
                                                  Navigator.of(context)
                                                      .pop(); // Fermer la boîte de dialogue
                                                },
                                                child: const Text("Cancel"),
                                              ),
                                              TextButton(
                                                onPressed: () async {
                                                  Navigator.of(context).pop();
                                                  await deleteLicense(license);
                                                },
                                                child: const Text("Delete"),
                                              ),
                                            ],
                                          );
                                        },
                                      );
                                    },
                                    child: const Text(
                                      'Delete',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: 20,
              right: 20,
              child: Align(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AddLicense(),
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
                    'Add License',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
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
                  MaterialPageRoute(builder: (context) => HomePage(token: widget.token,)),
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
                  MaterialPageRoute(
                      builder: (context) =>  GestionLicense(token: widget.token,)),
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
                  MaterialPageRoute(
                      builder: (context) => AddAdmin(
                            token: widget.token,
                          )),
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
                  MaterialPageRoute(
                      builder: (context) =>  SupervisorPage(token: widget.token,)),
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
                  MaterialPageRoute(builder: (context) => const Updatepage()),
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
    );
  }
}

class License {
  final String id;
  final String name;
  final String type;
  final String period;
  final String user;

  License({
    required this.id,
    required this.name,
    required this.type,
    required this.period,
    required this.user,
  });

  factory License.fromJson(Map<String, dynamic> json) {
    return License(
      id: json['_id'] != null ? json['_id'] as String : '',
      name: json['name'] != null ? json['name'] as String : '',
      type: json['type'] != null ? json['type'] as String : '',
      period: json['period'] != null ? json['period'] as String : '',
      user: json['user'] != null ? json['user'] as String : '',
    );
  }
}
