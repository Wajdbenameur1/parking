import 'dart:convert';
import 'package:admiin/adminsee.dart';
import 'package:admiin/chat.dart';
import 'package:admiin/config.dart';
import 'package:admiin/dashboard.dart';
import 'package:admiin/homea_page.dart';
import 'package:admiin/login_page.dart';
import 'package:admiin/profileadmin.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:jwt_decoder/jwt_decoder.dart';

class SupervisoraPage extends StatefulWidget {
  final dynamic token;

  const SupervisoraPage({Key? key, required this.token}) : super(key: key);

  @override
  _SupervisoraPageState createState() => _SupervisoraPageState();
}

class _SupervisoraPageState extends State<SupervisoraPage> {
  late String userId;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String searchQuery = '';
  List<Map<String, dynamic>> supervisors = [];

  @override
  void initState() {
    super.initState();
    fetchData();
    Map<String, dynamic> jwtDecodedToken = JwtDecoder.decode(widget.token);

    userId = jwtDecodedToken['_id'];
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
    final storage = FlutterSecureStorage();
    return storage.read(key: 'token');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      key: _scaffoldKey,
      body: Column(
        children: [
          const SizedBox(height: 50),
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
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                buildDataTableWithTitle('', supervisors),
              ],
            ),
          ),
        ],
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
                  MaterialPageRoute(
                    builder: (context) => HomeaPage(token: widget.token),
                  ),
                );
              },
            ),
            ListTile(
              leading: Image.asset(
                'lib/images/chaticon.png',
                width: 30,
              ),
              title: const Text(
                'Chat',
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
                    builder: (context) => ChatPageAdmin(),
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
                'See Admin',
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
                      builder: (context) => AddAdmina(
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
                      builder: (context) => SupervisoraPage(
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
                  MaterialPageRoute(builder: (context) =>  Dashboard(token: widget.token,)),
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
                        VerifyFreeLicenseaPage(userId: userId),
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
    );
  }

  Widget buildDataTableWithTitle(
      String title, List<Map<String, dynamic>> dataList) {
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
            ],
            rows: dataList
                .where(
                    (supervisor) => supervisor['email'].contains(searchQuery))
                .map((data) {
              final id = data['_id'] as String;
              final truncatedId =
                  id.substring(id.length - 3); // Extract last 3 digits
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
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}