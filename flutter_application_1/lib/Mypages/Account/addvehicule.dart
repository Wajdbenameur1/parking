// ignore_for_file: use_build_context_synchronously, avoid_print

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/Account/account_page.dart';
import 'package:flutter_application_1/Mypages/App%20config/config.dart';
import 'package:flutter_application_1/components/VehiculeType.dart';
import 'package:flutter_application_1/components/my_textfield.dart';
import 'package:http/http.dart' as http;

class AddVehicle extends StatefulWidget {
  final String userId;
  final String email;
  final String username;

  const AddVehicle(
      {Key? key,
      required this.userId,
      required this.email,
      required this.username})
      : super(key: key);

  @override
  State<AddVehicle> createState() => _AddVehiclePageState();
}

class _AddVehiclePageState extends State<AddVehicle> {
  String? email;
  String? username;
  String? userId;
  late TextEditingController vehicleNumberPlateController;
  late String selectedVehicleType;
  @override
  void initState() {
    super.initState();
    username = widget.username;
    email = widget.email;
    selectedVehicleType = ''; // Initial value for vehicle type
    vehicleNumberPlateController = TextEditingController();
  }

  @override
  void dispose() {
    vehicleNumberPlateController.dispose();
    super.dispose();
  }

  Future<void> addVehicle() async {
    userId = widget.userId;
    // Vérifier si userId est null
    if (userId == null) {
      print('User ID is null');
      return; // Arrêter l'exécution de la méthode addVehicle
    }

    // Si userId n'est pas null, continuer avec le reste du code
    String vehicleType = selectedVehicleType;
    String vehicleNumberPlate = vehicleNumberPlateController.text;

    var vehicle = {
      "userId": userId,
      "type": vehicleType,
      "num": vehicleNumberPlate,
    };
    var response = await http.post(
      Uri.parse('${localhost}add-vehicle'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(vehicle),
    );
    print('Response status code: ${response.statusCode}');
  print('Response body: ${response.body}');
    if (response.statusCode == 201) {
  // Afficher un message de succès à l'utilisateur
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Vehicle added successfully'),
      backgroundColor: Colors.green,
    ),
  );
  Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => MyAccountPage(
                      email: email??"",
                      username:username??"",
                      userId: userId??"",
                    )));

} else {
  print('Failed to add vehicle: ${response.body}');
  print(userId);
  print(vehicleType);
  print(vehicleNumberPlate);
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Failed to add vehicle'),
      backgroundColor: Colors.red,
    ),
  );
}


    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        centerTitle: true,
        title: const Text(
          'Add Vehicule',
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
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(
                height: 40,
              ),
              const Row(
                children: [
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    'Add a new Vehicle:',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              const Row(
                children: [
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    'To add a new vehicle you have to enter the vehicle type \n as well as its plate number.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 40,
              ),
              const Row(
                children: [
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    'Vehicle Type:',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    const SizedBox(
                      width: 20,
                    ),
                    VehicleTypeContainer(
                      typeName: 'Car',
                      imagePath: 'lib/images/karehba.png',
                      isSelected: selectedVehicleType == 'Car',
                      onTap: () {
                        setState(() {
                          selectedVehicleType = 'Car';
                        });
                      },
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    VehicleTypeContainer(
                      typeName: 'Truck',
                      imagePath: 'lib/images/kamyoun.png',
                      isSelected: selectedVehicleType == 'Truck',
                      onTap: () {
                        setState(() {
                          selectedVehicleType = 'Truck';
                        });
                      },
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    VehicleTypeContainer(
                      typeName: 'Motorcycle',
                      imagePath: 'lib/images/moto.png',
                      isSelected: selectedVehicleType == 'Motorcycle',
                      onTap: () {
                        setState(() {
                          selectedVehicleType = 'Motorcycle';
                        });
                      },
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 40,
              ),
              const Row(
                children: [
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    'Vehicle Number Plate:',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 30,
              ),
              MyTextField(
                hintText: 'Enter Vehicle Plate Number',
                obscureText: false,
                controller: vehicleNumberPlateController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please Vehicle PlateNumber ';
                  }
                  return null;
                },
              ),
              const SizedBox(
                height: 40,
              ),
              Row(
                children: [
                  const SizedBox(
                    width: 20,
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MyAccountPage(
                            email: email ?? "",
                            username: username ?? "",
                            userId: userId ?? "",
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      'Go back',
                      style: TextStyle(
                        color: Color.fromRGBO(255, 205, 41, 1),
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 130,
                  ),
                  ElevatedButton(
                    onPressed: addVehicle,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      minimumSize: const Size(150, 40),
                    ),
                    child: const Text(
                      'Add',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
