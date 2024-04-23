// ignore_for_file: use_build_context_synchronously, avoid_print

import 'dart:convert';
import 'dart:io';

import 'package:admiin/components/mytextfield_page.dart';
import 'package:admiin/config.dart';
import 'package:admiin/parkingdesign.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

class AddNewPark extends StatefulWidget {
  const AddNewPark({Key? key}) : super(key: key);

  @override
  State<AddNewPark> createState() => _AddNewParkState();
}

class _AddNewParkState extends State<AddNewPark> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController longitudeController = TextEditingController();
  TextEditingController latitudeController = TextEditingController();
  TextEditingController adminController = TextEditingController();
  TextEditingController pricesController = TextEditingController();
  TextEditingController columnController = TextEditingController();
  TextEditingController rowController = TextEditingController();
  TextEditingController floorController = TextEditingController();

  TextEditingController descriptionController = TextEditingController();
  File? selectedImage;
  Future<void> _selectImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        selectedImage = File(pickedFile.path);
      });
    }
  }

  Future<String?> _uploadImage(File imageFile) async {
    try {
      // Créer une requête HTTP multipart pour envoyer l'image
      var request = http.MultipartRequest(
          'POST', Uri.parse('${localhost}parking/uploadImage'));
      request.files.add(http.MultipartFile(
          'image', imageFile.readAsBytes().asStream(), imageFile.lengthSync(),
          filename: imageFile.path.split('/').last));

      // Envoyer la requête et récupérer la réponse
      var response = await request.send();

      // Lire la réponse JSON
      var responseData = await response.stream.bytesToString();

      // Extraire l'URL de l'image à partir de la réponse JSON
      var imageUrl = jsonDecode(responseData)['imageUrl'];

      return imageUrl;
    } catch (error) {
      print('Error uploading image: $error');
      return null;
    }
  }

  Future<void> _addParking() async {
    String? imageUrl;
    if (selectedImage != null) {
      imageUrl = await _uploadImage(selectedImage!);
      if (imageUrl == null) {
        // Gérer l'erreur si l'upload de l'image échoue
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to upload image')),
        );
        return;
      }
    }

    if (_formKey.currentState!.validate()) {
      // Créer un objet contenant les données du formulaire
      final data = {
        'name': nameController.text,
        'longitude': longitudeController.text,
        'latitude': latitudeController.text,
        'admin': adminController.text,
        'price': double.parse(pricesController.text),
        'floors': [
          {
            'floorIndex': int.parse(floorController.text),
            'rows': int.parse(rowController.text),
            'columns': int.parse(columnController.text),
          }
        ],
        'description': descriptionController.text,
        'imageUrl': imageUrl,
      };

      // Convertir l'objet en JSON
      final jsonData = jsonEncode(data);

      try {
        // Envoyer la requête HTTP POST au serveur
        final response = await http.post(
          Uri.parse('${localhost}parking/addParking'),
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
          },
          body: jsonData,
        );

        if (response.statusCode == 201) {
          final responseData = jsonDecode(response.body);
          print(responseData);
          if (responseData.containsKey('parking') &&
              responseData['parking'].containsKey('_id')) {
            final parkingId = responseData['parking']['_id'];

            // Afficher un message de succès à l'utilisateur
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Parking added successfully')),
            );

            // Naviguer vers la page ParkingDesign en transmettant l'ID du parking ajouté
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ParkingDesign(
                  floors: int.parse(floorController.text),
                  columns: int.parse(columnController.text),
                  rows: int.parse(rowController.text),
                  parkingId: parkingId,
                ),
              ),
            );
          } else {
            // Afficher un message d'erreur à l'utilisateur
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                  content: Text('Failed to add parking. Parking ID not found')),
            );
          }
        } else {
          // Afficher un message d'erreur à l'utilisateur avec le message de la réponse
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text(
                    'Failed to add parking. ${jsonDecode(response.body)['error']}')),
          );
          print('Failed to add parking. ${jsonDecode(response.body)['error']}');
        }
      } catch (error) {
        // Gérer les erreurs de requête
        print('Error: $error');
        // Afficher un message d'erreur à l'utilisateur
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('An error occurred')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
          title: const Text(
            'Add New Parking',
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
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(
                  height: 50,
                ),
                const Row(
                  children: [
                    SizedBox(
                      width: 30,
                    ),
                    Text(
                      'Parking Name',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                MyTextField(
                  height: 20,
                  width: 400,
                  keyboardType: TextInputType.text,
                  controller: nameController,
                  hintText: 'Parking Name',
                  obscureText: false,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Parking Name';
                    }
                    return null;
                  },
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
                      'Address',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                MyTextField(
                  keyboardType: TextInputType.text,
                  height: 20,
                  width: 400,
                  controller: longitudeController,
                  hintText: 'Enter Longitude',
                  obscureText: false,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter parking Address';
                    }
                    return null;
                  },
                ),
                const SizedBox(
                  height: 10,
                ),
                MyTextField(
                  keyboardType: TextInputType.text,
                  height: 20,
                  width: 400,
                  controller: latitudeController,
                  hintText: 'Enter Latitude',
                  obscureText: false,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter parking Address';
                    }
                    return null;
                  },
                ),
                const SizedBox(
                  height: 20,
                ),
                const Row(
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          width: 30,
                        ),
                        Text(
                          'Places Number',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 100,
                    ),
                    Text(
                      'Price/H',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    MyTextField(
                      height: 20,
                      width: 160,
                      controller: floorController,
                      hintText: 'Floor Number',
                      obscureText: false,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter Floor number';
                        }
                        return null;
                      },
                    ),
                    MyTextField(
                      height: 20,
                      width: 160,
                      controller: pricesController,
                      hintText: 'Price/H',
                      keyboardType: TextInputType.number,
                      obscureText: false,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter Price/H';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                const Row(
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          width: 30,
                        ),
                        Text(
                          'Column',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 150,
                    ),
                    Text(
                      'Row',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    MyTextField(
                      height: 20,
                      width: 160,
                      controller: columnController,
                      hintText: 'Column',
                      obscureText: false,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter Column';
                        }
                        return null;
                      },
                    ),
                    MyTextField(
                      height: 20,
                      width: 160,
                      controller: rowController,
                      hintText: 'Row',
                      keyboardType: TextInputType.number,
                      obscureText: false,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter Row';
                        }
                        return null;
                      },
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
                      'Admin Name',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                MyTextField(
                  height: 20,
                  width: 400,
                  keyboardType: TextInputType.text,
                  controller: adminController,
                  hintText: '',
                  obscureText: false,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter admin name';
                    }
                    return null;
                  },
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
                      'Description',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  width: 360,
                  height: 200,
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(51, 81, 65, 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: TextField(
                    maxLines: null,
                    controller:
                        descriptionController, // Permet d'avoir un champ de texte multiligne
                    decoration: const InputDecoration(
                      hintText: 'Description',
                      hintStyle: TextStyle(color: Colors.grey),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(8),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                Row(
                  children: [
                    const SizedBox(
                      width: 20,
                    ),
                    ElevatedButton.icon(
                      onPressed: _selectImage,
                      icon: const Icon(
                        Icons.photo_camera,
                        color: Colors.white,
                      ),
                      label: const Text(
                        'Select Image',
                        style: TextStyle(color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromRGBO(51, 81, 65, 1),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(10), // Rayon du bouton
                        ),
                        minimumSize: const Size(170, 50),
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    ElevatedButton(
                      onPressed: _addParking,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromRGBO(255, 205, 41, 1),
                        minimumSize: const Size(170, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(10), // Rayon du bouton
                        ),
                      ),
                      child: const Text(
                        'Add Parking',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 40,
                )
              ],
            ),
          ),
        )));
  }
}
