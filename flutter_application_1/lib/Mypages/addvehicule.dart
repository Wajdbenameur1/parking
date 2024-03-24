import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/account_page.dart';
import 'package:flutter_application_1/components/VehiculeType.dart';
import 'package:flutter_application_1/components/my_textfield.dart';

class AddVehicle extends StatefulWidget {
  const AddVehicle({Key? key}) : super(key: key);

  @override
  State<AddVehicle> createState() => _AddVehiclePageState();
}

class _AddVehiclePageState extends State<AddVehicle> {
  late String email;
  late String username;
  String selectedVehicleType = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        centerTitle: true,
        title: const Text(
          'My account',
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
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email address ';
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
                            email: email,
                            username: username,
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
                    onPressed: () {},
                    child: const Text(
                      'Add',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      minimumSize: const Size(150, 40),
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
