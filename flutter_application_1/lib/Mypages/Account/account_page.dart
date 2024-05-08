// ignore_for_file: avoid_print, sized_box_for_whitespace, prefer_interpolation_to_compose_strings, prefer_const_constructors

import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/Account/addvehicule.dart';
import 'package:flutter_application_1/Mypages/App%20config/config.dart';
import 'package:flutter_application_1/Mypages/Account/credit_card_list.dart';
import 'package:flutter_application_1/Mypages/Account/edit_account.dart';
import 'package:flutter_application_1/Mypages/Authorization/login_page.dart';
import 'package:flutter_application_1/Mypages/Payment/paymentmethod.dart';
import 'package:flutter_application_1/Mypages/Account/vehicle_list_page.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ignore: must_be_immutable
class MyAccountPage extends StatefulWidget {
  final String email;
  final String username;
  final String userId;

  const MyAccountPage(
      {Key? key,
      required this.email,
      required this.username,
      required this.userId})
      : super(key: key);

  @override
  State<MyAccountPage> createState() => _MyAccountPageState();
}

class _MyAccountPageState extends State<MyAccountPage> {
  File? _image;
  final picker = ImagePicker();
  String? email;
  String? username;
  String? userId;

  @override
  void initState() {
    super.initState();
    email = widget.email;
    username = widget.username;
    userId = widget.userId;
  }

  Future<void> _deleteAccount() async {
    try {
      if (email != null) {
        var response = await http.delete(
          Uri.parse('${localhost}localhostdelete_account'),
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
          },
          body: jsonEncode(<String, String>{
            'email': email!,
          }),
        );

        if (response.statusCode == 200) {
          print('Account deleted successfully');
          // Vous pouvez ajouter d'autres actions ici, comme naviguer vers une page de confirmation.
        } else {
          print('Failed to delete account');
        }
      } else {
        print('Email is null');
      }
    } catch (e) {
      print('Error deleting account: $e');
    }
  }

  Future getImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    setState(() {
      if (pickedFile != null) {
        _image = File(pickedFile.path);
        _uploadProfilePhoto(); // Télécharger la photo de profil
      } else {
        print('No image selected.');
      }
    });
  }

  Future<void> _saveProfilePhoto(String photoPath) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('profilePhotoPath', photoPath);
    print('Saved profile photo path: $photoPath');
  }

  Future<void> _uploadProfilePhoto() async {
    if (_image == null) return;

    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('${localhost}upload'),
      );
      request.files.add(await http.MultipartFile.fromPath(
        'profilePhoto',
        _image!.path,
        filename: basename(_image!.path),
      ));

      var response = await request.send();

      if (response.statusCode == 200) {
        print('Photo uploaded successfully');
        await _saveProfilePhoto(_image!.path);
      } else {
        print('Failed to upload photo');
      }
    } catch (e) {
      print('Error uploading photo: $e');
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
          'My Account',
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
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: Image.asset('lib/images/edit.png', width: 40),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      EditAccountPage(email: email ?? "", userId: userId ?? ""),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: <Widget>[
              const SizedBox(height: 30),
              GestureDetector(
                onTap: getImage, // Sélectionner une nouvelle image
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: _image == null
                      ? const Icon(
                          Icons.account_circle,
                          size: 100,
                        )
                      : ClipOval(
                          child: Image.file(
                            _image!,
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                ),
              ),
              const SizedBox(
                height: 17,
              ),
              Text(
                '$username',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: Stack(
                      alignment: Alignment.centerLeft,
                      children: [
                        Container(
                          width: 357.0,
                          height: 57.0,
                          decoration: BoxDecoration(
                            color: const Color.fromRGBO(51, 81, 69, 1),
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                        ),
                        Row(
                          children: [
                            const SizedBox(
                              width: 10,
                            ),
                            const Icon(
                              Icons.email, // Icône d'email
                              color: Colors.white,
                              size: 30.0,
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Text(
                              '$email',
                              style: const TextStyle(
                                fontSize: 17.0,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              const Row(
                children: [
                  SizedBox(
                    width: 30,
                  ),
                  Text(
                    'Vehicules:',
                    style: TextStyle(
                      fontSize: 21.0,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              const Row(
                children: [
                  SizedBox(
                    width: 30,
                  ),
                  Text(
                    'To add or view all your vehicles, click on the “view vehicule \nlist” link dow below',
                    style: TextStyle(
                      fontSize: 13.5,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                children: [
                  const SizedBox(
                    width: 30,
                  ),
                  Container(
                    width: 350,
                    height: 70,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AddVehicle(
                              userId: userId ?? "",
                              username: username ?? "",
                              email: email ?? "",
                            ),
                          ),
                        );
                      },
                      // ignore: sort_child_properties_last
                      icon: const Icon(
                        Icons.add_circle,
                        color: Colors.white,
                        size: 30.0,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),

                        // Set the label color when the button is pressed
                      ),
                      label: const Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            'Add Vehicule',
                            style: TextStyle(fontSize: 17, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  SizedBox(
                    width: 33,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => VehicleList(
                                  userId: userId ?? "",
                                )), // Navigation vers la nouvelle page
                      );
                    },
                    child: Text(
                      'View Vehicle List ',
                      style: TextStyle(
                        fontSize: 14.5,
                        color: Color.fromRGBO(255, 205, 41, 1),
                      ),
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
                    width: 30,
                  ),
                  Text(
                    'Payment Methods:',
                    style: TextStyle(
                      fontSize: 21.0,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              const Row(
                children: [
                  SizedBox(
                    width: 30,
                  ),
                  Text(
                    'To add, delete or view all your Credit cards, click on the \n“view Creadit Card List” link dow below.',
                    style: TextStyle(
                      fontSize: 13.5,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                children: [
                  const SizedBox(
                    width: 30,
                  ),
                  Container(
                    width: 350,
                    height: 70,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PaymentMethod(userId: userId ?? "",
                              username: username ?? "",
                              email: email ?? "",),
                          ),
                        );
                      },
                      // ignore: sort_child_properties_last
                      icon: const Icon(
                        Icons.add_circle,
                        color: Colors.white,
                        size: 30.0,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),

                        // Set the label color when the button is pressed
                      ),
                      label: const Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            'Add Payment Method',
                            style: TextStyle(fontSize: 17, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  SizedBox(
                    width: 33,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => CreditCardList(
                                  userId: userId ?? "",
                                )), 
                      );
                    },
                    child: Text(
                      'View Credit Card List ',
                      style: TextStyle(
                        fontSize: 14.5,
                        color: Color.fromRGBO(255, 205, 41, 1),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                children: [
                  const SizedBox(
                    width: 10,
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      _deleteAccount();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LoginPage(),
                        ),
                      );
                    },
                    //
                    // ignore: sort_child_properties_last

                    icon: Transform.rotate(
                      angle: 4,
                      child: const Icon(
                        Icons.add_circle,
                        color: Colors.white,
                        size: 30.0,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      side: BorderSide.none,
                      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    label: const Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          'Delete Account',
                          style: TextStyle(fontSize: 17, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  const SizedBox(
                    width: 30,
                  ),
                  Container(
                    width: 350,
                    height: 0,
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: Color.fromRGBO(
                              51, 81, 69, 1), // Couleur de la ligne
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  const SizedBox(
                    width: 10,
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LoginPage(),
                        ),
                      );
                    },
                    //
                    // ignore: sort_child_properties_last

                    icon: Transform.rotate(
                      angle: 0,
                      child: const Icon(
                        Icons.logout,
                        color: Colors.white,
                        size: 30.0,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      side: BorderSide.none,
                      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    label: const Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          'Log out',
                          style: TextStyle(fontSize: 17, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  const SizedBox(
                    width: 30,
                  ),
                  Container(
                    width: 350,
                    height: 0,
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: Color.fromRGBO(
                              51, 81, 69, 1), // Couleur de la ligne
                          width: 1.5,
                        ),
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
