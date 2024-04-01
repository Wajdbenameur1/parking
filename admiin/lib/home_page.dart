import 'package:admiin/admin.dart';
import 'package:admiin/parking.dart';
import 'package:admiin/supervisor.dart';
import 'package:admiin/dashboard.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  // ignore: use_super_parameters
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        centerTitle: true,
        title: const Text(
          'Home Page',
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
      body: Column(
        children: [
          const SizedBox(height: 70),
          Row(
            children: [
              const SizedBox(width: 20),
              
              Row(
                children: [
                  GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SupervisorPage()),
                  );
                },
                  child:Stack(
                    children:[
                    Container(
                      width: 180, // Nouvelle largeur de l'image
                      height: 300, // Nouvelle hauteur de l'image
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.0),
                        color: const Color.fromRGBO(51, 81, 69, 1),
                        
                      ),
                    ),
                  Positioned(
                    top:40,
                    left:27,
                      child: Image.asset(
                      'lib/images/supervisor.png',
                      width: 130, // Nouvelle largeur de l'image
                      height: 130, // Nouvelle hauteur de l'image
                      fit: BoxFit.cover,
                                    ),
                    ),
                    const Positioned(
                      top: 230,
                      left: 20, // Adjust this value to position the text horizontally
                      child: SizedBox(
                         width: 140, // Adjust this value according to your container width
                         child: Center(
                            child: Text(
                             'Add Supervisor',
                              style: TextStyle(
                              color: Colors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                              ),
                            ),
                  
                  
                    ],
                  ),
                  ),
                ],
              ),
              const SizedBox(width: 10),
              
              Row(
                children: [
                  GestureDetector(
                  onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Dashboard()),
                  );
                },
                  child:Stack(
                    children:[
                    Container(
                      width: 180, // Nouvelle largeur de l'image
                      height: 300, // Nouvelle hauteur de l'image
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.0),
                        color: const Color.fromRGBO(51, 81, 69, 1),
                        
                      ),
                    ),
                     Positioned(
                    top:40,
                    left:30,
                      child: Image.asset(
                      'lib/images/Dashboard.png',
                      width: 130, // Nouvelle largeur de l'image
                      height: 130, // Nouvelle hauteur de l'image
                      fit: BoxFit.cover,
                                    ),
                    ),
                    const Positioned(
                      top: 230,
                      left: 30, // Adjust this value to position the text horizontally
                      child: SizedBox(
                         width: 120, // Adjust this value according to your container width
                         child: Center(
                            child: Text(
                             'Dashboard',
                              style: TextStyle(
                              color: Colors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                              ),
                            ),
                          ],
                        ),
                  ),
                ],
              ),
        ],
      ),
      const SizedBox(height: 20,),
      Row(
            children: [
              const SizedBox(width: 20),
              
              Row(
                children: [
                  GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AddParking()),
                  );
                },
                  child:Stack(
                    children:[
                    Container(
                      width: 180, // Nouvelle largeur de l'image
                      height: 300, // Nouvelle hauteur de l'image
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.0),
                        color: const Color.fromRGBO(51, 81, 69, 1),
                        
                      ),
                    ),
                  Positioned(
                    top:40,
                    left:40,
                      child: Image.asset(
                      'lib/images/parking.png',
                      width: 130, // Nouvelle largeur de l'image
                      height: 130, // Nouvelle hauteur de l'image
                      fit: BoxFit.cover,
                                    ),
                    ),
                    const Positioned(
                      top: 220,
                      left: 30, // Adjust this value to position the text horizontally
                      child: SizedBox(
                         width: 120, // Adjust this value according to your container width
                         child: Center(
                            child: Text(
                             'Add Parking',
                              style: TextStyle(
                              color: Colors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                              ),
                            ),
                  
                  
                    ],
                  ),
                  ),
                ],
              ),
              const SizedBox(width: 10),
              
              Row(
                children: [
                  GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AddAdmin()),
                  );
                },
                  child:Stack(
                    children:[
                    Container(
                      width: 180, // Nouvelle largeur de l'image
                      height: 300, // Nouvelle hauteur de l'image
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.0),
                        color: const Color.fromRGBO(51, 81, 69, 1),
                        
                      ),
                    ),
                     Positioned(
                    top:40,
                    left:35,
                      child: Image.asset(
                      'lib/images/administrator.png',
                      width: 130, // Nouvelle largeur de l'image
                      height: 130, // Nouvelle hauteur de l'image
                      fit: BoxFit.cover,
                                    ),
                    ),
                    const Positioned(
                      top: 220,
                      left: 30, // Adjust this value to position the text horizontally
                      child: SizedBox(
                         width: 120, // Adjust this value according to your container width
                         child: Center(
                            child: Text(
                             'Add Admin',
                              style: TextStyle(
                              color: Colors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                              ),
                            ),
                          ],
                        ),
                  ),
                ],
              ),
        ],
      ),
      

    ],
  ),

  );
  }
}