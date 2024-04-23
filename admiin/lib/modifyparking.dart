// ignore_for_file: use_build_context_synchronously, avoid_print

import 'dart:convert';
import 'dart:io';
import 'package:admiin/config.dart';
import 'package:http/http.dart' as http;
import 'package:admiin/components/mytextfield_page.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ModifyParking extends StatefulWidget {
  final String parkingId;

  const ModifyParking({Key? key, required this.parkingId}) : super(key: key);

  @override
  State<ModifyParking> createState() => _ModifyParkingState();
}

class _ModifyParkingState extends State<ModifyParking> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController longitudeController = TextEditingController();
  TextEditingController latitudeController = TextEditingController();
  TextEditingController placesController = TextEditingController();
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

  @override
  void initState() {
    super.initState();
    fetchParkingInfo(widget.parkingId);
  }

  void fetchParkingInfo(String parkingId) async {
    final response = await http.get(Uri.parse(
        '${localhost}parking/$parkingId')); // Utilisez l'ID dans l'URL de la requête
    if (response.statusCode == 200) {
      final dynamic parsed = jsonDecode(response.body);
      final parking = Parking.fromJson(parsed);
      setState(() {
        nameController.text = parking.name;
        longitudeController.text = parking.longitude;
        latitudeController.text = parking.latitude;
        placesController.text = parking.places.toString();
        pricesController.text = parking.price.toString();
        columnController.text = parking.column;
        rowController.text = parking.row;
        floorController.text = parking.floor;
        descriptionController.text = parking.description;
      });
    } else {
      throw Exception('Failed to load parking information');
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

  void _modifyParking() async {
    if (_formKey.currentState!.validate()) {
      try {
        // Récupérer les données modifiées depuis les contrôleurs
        String name = nameController.text;
        String longitude = longitudeController.text;
        String latitude = latitudeController.text;
        String column = columnController.text;
        String row = rowController.text;
        int places = int.parse(placesController.text);
        double price = double.parse(pricesController.text);
        String description = descriptionController.text;
        String floor = floorController.text;

        // Créer un objet JSON contenant les données modifiées
        Map<String, dynamic> modifiedData = {
          'name': name,
          'latitude': latitude,
          'longitude': longitude,
          'column': column,
          'row': row,
          'places': places,
          'price': price,
          'floor':floor,
          'description': description,
        };

        // Vérifier s'il y a une nouvelle image sélectionnée
        if (selectedImage != null) {
          // Envoyer la nouvelle image au serveur pour la télécharger
          String? imageUrl = await _uploadImage(selectedImage!);
          if (imageUrl != null) {
            // Si l'upload de l'image réussit, inclure son URL dans les données modifiées
            modifiedData['imageUrl'] = imageUrl;
          }
        }

        // Convertir l'objet JSON en chaîne JSON
        String jsonBody = jsonEncode(modifiedData);

        // Envoyer les données modifiées au serveur
        final response = await http.put(
          Uri.parse('${localhost}parking/${widget.parkingId}'),
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
          },
          body: jsonBody,
        );

        if (response.statusCode == 200) {
          // Si la modification réussit, afficher un message de succès
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Parking modified successfully')),
          );
        } else {
          // Si la modification échoue, afficher un message d'erreur
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to modify parking')),
          );
        }
      } catch (error) {
        // En cas d'erreur, afficher un message d'erreur
        print('Error modifying parking: $error');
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
          backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
          centerTitle: true,
          title: const Text(
            'Modify Information',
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
                      controller: placesController,
                      hintText: 'Places Number',
                      obscureText: false,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter Places Number';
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
                      'Floor Number',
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
                  controller: floorController,
                  hintText: '',
                  obscureText: false,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Floor Number';
                    }
                    return null;
                  },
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
                      onPressed: _modifyParking,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromRGBO(255, 205, 41, 1),
                        minimumSize: const Size(170, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(10), // Rayon du bouton
                        ),
                      ),
                      child: const Text(
                        'Modify Parking ',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        )));
  }
}

class Parking {
  final String name;
  final int places;
  final String id;
  final String longitude;
  final String latitude;
  final String column;
  final String row;
  final double price;
  final String floor;
  final String description;

  Parking(
      {required this.id,
      required this.name,
      required this.places,
      required this.longitude,
      required this.latitude,
      required this.column,
      required this.row,
      required this.description,
      required this.price,
      required this.floor});

  factory Parking.fromJson(Map<String, dynamic> json) {
    final id = json['_id']; // Extraire l'ID
    print('ID extrait: $id'); // Imprimer l'ID extrait
    return Parking(
      id: id != null ? id as String : '', // Assigner l'ID à l'objet Parking
      name: json['name'] != null ? json['name'] as String : '',
      places: json['places'] != null ? json['places'] as int : 0,
      longitude: json['longitude'] != null ? json['longitude'] as String : '',
      latitude: json['latitude'] != null ? json['latitude'] as String : '',
      column: json['column'] != null ? json['column'] as String : '',
      row: json['row'] != null ? json['row'] as String : '',
      floor: json['floor'] != null ? json['floor'] as String : '',

      description:
          json['description'] != null ? json['description'] as String : '',
      price: json['price'] != null ? (json['price'] as int) / 1.0 : 0,
    );
  }
}
