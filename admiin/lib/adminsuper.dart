import 'dart:convert';
import 'package:admiin/addparking.dart';
import 'package:admiin/dashboard.dart';
import 'package:admiin/home_supervisor.dart';
import 'package:admiin/login_page.dart';
import 'package:admiin/profilepage.dart';
import 'package:admiin/supervisorsee.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:admiin/add_admin_page.dart';
import 'package:admiin/config.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class AddAdminSuper extends StatefulWidget {
  final dynamic token;
  const AddAdminSuper({Key? key, required this.token}) : super(key: key);

  @override
  _AddAdminSuperState createState() => _AddAdminSuperState();
}

class _AddAdminSuperState extends State<AddAdminSuper> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  List<Map<String, dynamic>> admins = [];
  String searchQuery = '';
  late String userId;

  @override
  void initState() {
    super.initState();
    fetchData();
    Map<String, dynamic> jwtDecodedToken = JwtDecoder.decode(widget.token);

    userId = jwtDecodedToken['_id'];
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
      key: _scaffoldKey,
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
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
                    builder: (context) =>
                        HomeSupervisorPage(token: widget.token),
                  ),
                );
              },
            ),
            ListTile(
              leading: Image.asset(
                'lib/images/parkingicon.png',
                width: 30,
              ),
              title: const Text(
                'Add Parking',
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
                    builder: (context) => AddParking(token: widget.token),
                  ),
                );
              },
            ),
            ListTile(
              leading: Image.asset(
                'lib/images/setting.png',
                width: 30,
              ),
              title: const Text(
                'Add Admin',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AddAdminPage()),
                );
              },
            ),
            ListTile(
              leading: Image.asset(
                'lib/images/super.png',
                width: 30,
              ),
              title: const Text(
                'See Supervisor',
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
                      builder: (context) => SupervisorSeePage(
                            token: widget.token,
                          )),
                );
              },
            ),
            ListTile(
              leading: Image.asset(
                'lib/images/menu.png',
                width: 25,
              ),
              title: const Text(
                'Dashboard',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Dashboard()),
                );
              },
            ),
            const SizedBox(height: 250),
            ListTile(
              leading: Image.asset(
                'lib/images/view.png',
                width: 25,
              ),
              title: const Text(
                'Profile',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                // Here you should replace userId with your actual user ID
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        VerifyFreeLicensePage(userId:userId),
                  ),
                );
              },
            ),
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
      body: Column(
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
          SizedBox(height: 20),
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
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  buildDataTableWithTitle(
                    '',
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
        child: const Icon(
          Icons.add,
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
