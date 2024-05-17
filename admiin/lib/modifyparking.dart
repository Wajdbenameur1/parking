import 'dart:convert';
import 'dart:io';
import 'package:admiin/addparking.dart';
import 'package:admiin/components/mytextP.dart';
import 'package:admiin/config.dart';
import 'package:http/http.dart' as http;
import 'package:admiin/components/mytextfield_page.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ModifyParking extends StatefulWidget {
  final String parkingId;
  final String token;
  const ModifyParking({Key? key, required this.parkingId, required this.token})
      : super(key: key);

  @override
  State<ModifyParking> createState() => _ModifyParkingState();
}

class _ModifyParkingState extends State<ModifyParking> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController longitudeController = TextEditingController();
  TextEditingController latitudeController = TextEditingController();
  TextEditingController adminController = TextEditingController();
  TextEditingController placesController = TextEditingController();
  TextEditingController pricePerHourController = TextEditingController();
  TextEditingController pricePerDayController = TextEditingController();
  TextEditingController pricePerMonthController = TextEditingController();
  TextEditingController pricePerSixMonthsController = TextEditingController();
  TextEditingController firstFloorRowsController = TextEditingController();
  TextEditingController firstFloorColumnsController = TextEditingController();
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

  List<Floor> floors = []; // Add this to your _ModifyParkingState class

  void fetchParkingInfo(String parkingId) async {
    try {
      final response = await http
          .get(Uri.parse('${localhost}parking/getparking/$parkingId'));
      print('Response status code: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final dynamic parsed = jsonDecode(response.body);
        final parking = Parking.fromJson(parsed);

        setState(() {
          nameController.text = parking.name;
          longitudeController.text = parking.longitude;
          latitudeController.text = parking.latitude;
          adminController.text = parking.admin;
          pricePerHourController.text = parking.pricing['perHour'].toString();
          pricePerDayController.text = parking.pricing['perDay'].toString();
          pricePerMonthController.text = parking.pricing['perMonth'].toString();
          pricePerSixMonthsController.text =
              parking.pricing['perSixMonths'].toString();
          placesController.text = parking.places.toString();
          floorController.text =
              parking.floors.isNotEmpty ? parking.floors[0].floorIndex : '';
          floors = parking.floors;
          descriptionController.text = parking.description;
          if (floors.isNotEmpty) {
            firstFloorRowsController.text = floors[0].rows.toString();
            firstFloorColumnsController.text = floors[0].columns.toString();
          }
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Parking information loaded successfully')),
        );
      } else {
        print('Unexpected status code: ${response.statusCode}');
        throw Exception('Failed to load parking information');
      }
    } catch (error) {
      print('Error: $error');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text(
                'Failed to load parking information. Please try again later.')),
      );
    }
  }

  Future<String?> _uploadImage(File imageFile) async {
    try {
      var request = http.MultipartRequest(
          'POST', Uri.parse('${localhost}parking/uploadImage'));
      request.files.add(http.MultipartFile(
          'image', imageFile.readAsBytes().asStream(), imageFile.lengthSync(),
          filename: imageFile.path.split('/').last));

      var response = await request.send();
      var responseData = await response.stream.bytesToString();
      var imageUrl = jsonDecode(responseData)['imageUrl'];

      return imageUrl;
    } catch (error) {
      print('Error uploading image: $error');
      return null;
    }
  }

  void showErrorDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              child: const Text("OK"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _modifyParking() async {
    if (_formKey.currentState!.validate()) {
      try {
        String name = nameController.text;
        String longitude = longitudeController.text;
        String latitude = latitudeController.text;
        double pricePerHour = double.parse(pricePerHourController.text);
        double pricePerDay = double.parse(pricePerDayController.text);
        double pricePerMonth = double.parse(pricePerMonthController.text);
        double pricePerSixMonths =
            double.parse(pricePerSixMonthsController.text);
        String description = descriptionController.text;
        String admin = adminController.text;

        Map<String, dynamic> modifiedData = {
          'name': name,
          'latitude': latitude,
          'longitude': longitude,
          'admin': admin,
          'pricing': {
            'perHour': pricePerHour,
            'perDay': pricePerDay,
            'perMonth': pricePerMonth,
            'perSixMonths': pricePerSixMonths,
          },
          'description': description,
        };

        if (selectedImage != null) {
          String? imageUrl = await _uploadImage(selectedImage!);
          if (imageUrl != null) {
            modifiedData['imageUrl'] = imageUrl;
          }
        }

        String jsonBody = jsonEncode(modifiedData);

        final response = await http.put(
          Uri.parse('${localhost}parking/${widget.parkingId}'),
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
          },
          body: jsonBody,
        );

        if (response.statusCode == 200) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Parking modified successfully')),
          );
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => AddParking(token: widget.token)));
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to modify parking')),
          );
        }
      } catch (error) {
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
            child: Column(children: [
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
                        'Price/H',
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
                    'Price/Day',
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
                    controller: pricePerHourController,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter Price/H';
                      }
                      return null;
                    },
                    hintText: 'Price/Hour',
                    obscureText: false,
                  ),
                
                  MyTextField(
                    height: 20,
                    width: 160,
                    controller: pricePerDayController,
                    hintText: 'Price/Day',
                    keyboardType: TextInputType.number,
                    obscureText: false,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter Price/Day';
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
                        'Price/Month',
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
                    'Price/6 Months',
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
                    controller: pricePerMonthController,
                    hintText: 'Price/Month',
                    obscureText: false,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter Price/Month';
                      }
                      return null;
                    },
                  ),
                  MyTextField(
                    height: 20,
                    width: 160,
                    controller: pricePerSixMonthsController,
                    hintText: 'Price/6 Months',
                    keyboardType: TextInputType.number,
                    obscureText: false,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter Price/6 Months';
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
                        'Floor number',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: () => showErrorDialog(
                        "Error", "You cannot change the row number."),
                    child: MyTextP(
                      enabled: false,
                      height: 20,
                      width: 160,
                      controller: floorController,
                      hintText: 'floor Number',
                      obscureText: false,
                      keyboardType: TextInputType.number,
                    ),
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
                  GestureDetector(
                    onTap: () => showErrorDialog(
                        "Error", "You cannot change the row number."),
                    child: MyTextP(
                      height: 20,
                      width: 160,
                      controller: firstFloorColumnsController,
                      hintText: 'Column',
                      obscureText: false,
                      enabled: false,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => showErrorDialog(
                        "Error", "You cannot change the row number."),
                    child: MyTextP(
                      enabled: false,
                      height: 20,
                      width: 160,
                      controller: firstFloorRowsController,
                      hintText: 'Row',
                      keyboardType: TextInputType.number,
                      obscureText: false,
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
                    'Admin Responsible',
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
                controller: adminController,
                keyboardType: TextInputType.text,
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
            ]),
          ),
        )));
  }
}

class Floor {
  final String floorIndex;
  final int rows; // Non-nullable int
  final int columns; // Non-nullable int

  Floor({
    required this.floorIndex,
    required this.rows,
    required this.columns,
  });

  factory Floor.fromJson(Map<String, dynamic> json) {
    return Floor(
      floorIndex: json['floorIndex'],
      rows: json['rows'] ?? 0, // Default value if null
      columns: json['columns'] ?? 0, // Default value if null
    );
  }
}

class Parking {
  final String id;
  final String name;
  final int places; // Non-nullable int
  final String longitude;
  final String latitude;
  final String admin;
  final Map<String, dynamic> pricing;
  final List<Floor> floors;
  final String description;

  Parking({
    required this.id,
    required this.name,
    required this.places,
    required this.longitude,
    required this.latitude,
    required this.admin,
    required this.pricing,
    required this.floors,
    required this.description,
  });

  factory Parking.fromJson(Map<String, dynamic> json) {
    return Parking(
      id: json['_id'],
      name: json['name'],
      places: json['places'] ?? 0, // Default value if null
      longitude: json['longitude'],
      latitude: json['latitude'],
      admin: json['admin'],
      pricing: json['pricing'],
      floors: (json['floors'] as List)
          .map((floor) => Floor.fromJson(floor))
          .toList(),
      description: json['description'],
    );
  }
}
