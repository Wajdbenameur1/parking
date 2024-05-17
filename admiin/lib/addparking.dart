import 'dart:convert';
import 'package:admiin/add_admin_page.dart';
import 'package:admiin/config.dart';
import 'package:admiin/home_supervisor.dart';
import 'package:admiin/modifyparking.dart';
import 'package:admiin/profilepage.dart';
import 'package:admiin/supervisorsee.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:admiin/addnewpark.dart';
import 'package:admiin/dashboard.dart';
import 'package:admiin/login_page.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class AddParking extends StatefulWidget {
  final dynamic token;

  const AddParking({Key? key, required this.token}) : super(key: key);

  @override
  State<AddParking> createState() => _AddParkingState();
}

class _AddParkingState extends State<AddParking> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String searchQuery = '';
  List<Parking> _parkings = [];
  late String userId;

  @override
  void initState() {
    super.initState();
    _fetchUserId();
  }

  Future<void> _fetchUserId() async {
    Map<String, dynamic> jwtDecodedToken = JwtDecoder.decode(widget.token);
    userId = jwtDecodedToken['_id'];
    _fetchParkings();
  }

  Future<void> deleteParking(Parking parking) async {
    try {
      final response = await http.delete(
        Uri.parse('${localhost}parking/${parking.id}'),
        headers: {"Content-Type": "application/json"},
      );
      if (response.statusCode == 200) {
        setState(() {
          _parkings.remove(parking);
        });
        showSnackBar('Parking supprimé avec succès');
      } else {
        showSnackBar('Failed to delete parking');
      }
    } catch (error) {
      showSnackBar('An error occurred while deleting parking');
    }
  }

  Future<void> _fetchParkings() async {
    try {
      final response = await http.get(
        Uri.parse('${localhost}parking/getparkings?userId=$userId'),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${widget.token}"
        },
      );
      if (response.statusCode == 200) {
        print('Data successfully fetched :  ${response.body}');

        final List<dynamic> responseData = json.decode(response.body);
        setState(() {
          _parkings = responseData
              .map((data) => Parking.fromJson(data))
              .where((parking) => parking.supervisorID == userId)
              .toList();
        });
      } else {
        print(
            'Failed to fetch parkings - ${response.statusCode}: ${response.body}');
      }
    } catch (error) {
      print('An error occurred while fetching parkings: $error');
    }
  }

  void showSnackBar(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      _scaffoldKey.currentState!.openDrawer();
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
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 16),
                    isCollapsed: true,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columnSpacing: 20,
                  columns: const <DataColumn>[
                    DataColumn(
                      label: Text(
                        'Park',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    DataColumn(
                      label: Text(
                        'Total \n Places',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    DataColumn(
                      label: Text(
                        'Occupied \n Places',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    DataColumn(
                      label: Text(
                        'Reserved\n Places',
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
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    DataColumn(
                      label: Text(
                        '',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                  rows: _parkings
                      .map(
                        (parking) => DataRow(
                          cells: <DataCell>[
                            DataCell(Text(
                              parking.name,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 11),
                            )),
                            DataCell(Text(
                                parking.selectedPlacesCount.toString(),
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 11))),
                            DataCell(Text(
                                parking.occupiedPlacesCount.toString(),
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 11))),
                            DataCell(Text(
                                parking.reservedPlacesCount.toString(),
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 11))),
                            DataCell(
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ModifyParking(
                                        parkingId: parking.id,
                                        token: widget.token,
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
                                              Navigator.of(context).pop();
                                            },
                                            child: const Text("Cancel"),
                                          ),
                                          TextButton(
                                            onPressed: () async {
                                              Navigator.of(context).pop();
                                              await deleteParking(parking);
                                            },
                                            child: const Text("Delete"),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                                child: const Icon(
                                  Icons.delete,
                                  color: Color.fromRGBO(255, 205, 41, 1),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),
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
                  MaterialPageRoute(
                      builder: (context) => HomeSupervisorPage(
                            token: widget.token,
                          )),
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
                      builder: (context) => AddParking(
                            token: widget.token,
                          )),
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
                  MaterialPageRoute(
                      builder: (context) => AddAdminPage(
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
                  MaterialPageRoute(
                      builder: (context) => Dashboard(
                            token: widget.token,
                          )),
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
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => VerifyFreeLicensePage(
                            userId: userId,
                          )),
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
      floatingActionButton: Positioned(
        bottom: 20,
        right: 20,
        child: Align(
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddNewPark(token: widget.token),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromRGBO(255, 205, 41, 1),
              minimumSize: const Size(150, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              'Add Parking',
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class Parking {
  final String name;
  final int selectedPlacesCount;
  final int occupiedPlacesCount;
  final int reservedPlacesCount;
  final String id;
  final String supervisorID;

  Parking({
    required this.reservedPlacesCount,
    required this.occupiedPlacesCount,
    required this.id,
    required this.name,
    required this.selectedPlacesCount,
    required this.supervisorID,
  });

  factory Parking.fromJson(Map<String, dynamic> json) {
    final id = json['_id']; // Extract ID
    print('Extracted ID: $id'); // Print the extracted ID
    return Parking(
      id: id != null ? id as String : '', // Assign ID to Parking object
      name: json['name'] != null ? json['name'] as String : '',
      selectedPlacesCount: json['selectedPlacesCount'] != null
          ? json['selectedPlacesCount'] as int
          : 0,
          occupiedPlacesCount: json['occupiedPlacesCount'] != null
          ? json['occupiedPlacesCount'] as int
          : 0,
          reservedPlacesCount: json['reservedPlacesCount'] != null
          ? json['reservedPlacesCount'] as int
          : 0,
      supervisorID:
          json['supervisor'] != null ? json['supervisor'] as String : '',
    );
  }
}
