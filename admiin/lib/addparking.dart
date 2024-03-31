// ignore_for_file: deprecated_member_use

import 'package:admiin/addnewpark.dart';
import 'package:flutter/material.dart';
import 'package:admiin/addadmin.dart';
import 'package:admiin/addsupervisor.dart';
import 'package:admiin/dashboard.dart';
import 'package:admiin/login_page.dart';

class AddParking extends StatefulWidget {
  const AddParking({Key? key}) : super(key: key);

  @override
  State<AddParking> createState() => _AddParkingState();
}

class _AddParkingState extends State<AddParking> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20),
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
                  hintStyle: TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: const Color.fromRGBO(51, 81, 69, 1),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  isCollapsed: true, // Makes the TextField height match the contentPadding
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
                            'ID',
                            style: TextStyle(color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                            ),
                            
                          ),
                          
                          
                        ),
                        DataColumn(
                          label: Text(
                            'Park',
                            style: TextStyle( color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            'Total \n Places',
                            style: TextStyle(color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            'Occupied \n Places',
                            style: TextStyle(color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            'Reserved\n Places',
                            style: TextStyle(color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            '',
                            style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            '',
                            style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                      rows: const <DataRow>[
                        DataRow(
                          cells: <DataCell>[
                            DataCell(Text('')),
                            DataCell(Text('')),
                            DataCell(Text('')),
                            DataCell(Text('')),
                            DataCell(Text('')),
                            DataCell(Text('')),
                            DataCell(Text('')),
                          ],
                        ),
                        
                        
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: 20,
              right: 20,
              child: Align(
                
                child: ElevatedButton(onPressed:(){
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>AddNewPark() ,
                        ),
                      );
                
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromRGBO(255, 205, 41, 1),
                  minimumSize: const Size(150, 50),
                  shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10), // Rayon du bouton
                   ),
                ),
                 child: const Text('Add Parking',
                 style: TextStyle(color: Colors.black,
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
                  MaterialPageRoute(builder: (context) => Dashboard()),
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
                  MaterialPageRoute(builder: (context) => AddParking()),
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
                  MaterialPageRoute(builder: (context) => AddAdmin()),
                );
              },
            ),
            ListTile(
              leading: Image.asset(
                'lib/images/super.png',
                width: 30,
              ),
              title: const Text(
                'Add Supervisor',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AddSupervisor()),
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
                  MaterialPageRoute(builder: (context) => Dashboard()),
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
                  MaterialPageRoute(builder: (context) => LoginPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
