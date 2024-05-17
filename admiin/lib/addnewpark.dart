import 'dart:convert';
import 'dart:io';
import 'package:admiin/components/mytextfield_page.dart';
import 'package:admiin/config.dart';
import 'package:admiin/parkingdesign.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:jwt_decode/jwt_decode.dart';

class AddNewPark extends StatefulWidget {
  final String token;
  const AddNewPark({Key? key, required this.token}) : super(key: key);

  @override
  State<AddNewPark> createState() => _AddNewParkState();
}

class _AddNewParkState extends State<AddNewPark> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController longitudeController = TextEditingController();
  TextEditingController latitudeController = TextEditingController();
  TextEditingController adminEmailController = TextEditingController();
  TextEditingController pricePerHourController = TextEditingController();
  TextEditingController pricePerDayController = TextEditingController();
  TextEditingController pricePerMonthController = TextEditingController();
  TextEditingController pricePerSixMonthsController = TextEditingController();
  TextEditingController columnController = TextEditingController();
  TextEditingController rowController = TextEditingController();
  TextEditingController floorController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  File? selectedImage;
  late String userId;

  @override
  void initState() {
    super.initState();
    // Decode the token and extract the user ID
    Map<String, dynamic> decodedToken = Jwt.parseJwt(widget.token);
    userId = decodedToken['_id'];
    print('$userId');
  }

  Future<void> _selectImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        selectedImage = File(pickedFile.path);
      });
    }
  }

  Future<bool> _validateAdmin(String adminEmail) async {
    try {
      final response = await http.get(
        Uri.parse('${localhost}admins/getadmin?email=$adminEmail'),
        headers: {"Content-Type": "application/json"},
      );
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        dynamic data = jsonDecode(response.body);

        // Check if the admin was found
        if (data != null && data['_id'] != null) {
          print('$adminEmail exists in the database.');
          return true;
        } else {
          print('$adminEmail does not exist in the database.');
          return false;
        }
      } else if (response.statusCode == 404) {
        print('Admin not found for $adminEmail');
        return false;
      } else {
        print('Failed to validate admin: ${response.statusCode}');
        return false;
      }
    } catch (error) {
      print('Error validating admin: $error');
      return false;
    }
  }

  void _showAdminNotFoundError() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Admin Not Found'),
          content: const Text('The provided admin email does not exist.'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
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

  Future<void> _addParking(String tokenP) async {
    final String name = adminEmailController.text.trim();
    final bool isValidAdmin = await _validateAdmin(name);

    if (!isValidAdmin) {
      _showAdminNotFoundError();
      return;
    }

    String? imageUrl;
    if (selectedImage != null) {
      imageUrl = await _uploadImage(selectedImage!);
      if (imageUrl == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to upload image')),
        );
        return;
      }
    }

    if (_formKey.currentState!.validate()) {
      final pricing = {
        'perHour': double.parse(pricePerHourController.text),
        'perDay': double.parse(pricePerDayController.text),
        'perMonth': double.parse(pricePerMonthController.text),
        'perSixMonths': double.parse(pricePerSixMonthsController.text),
      };

      final data = {
        'userId': userId,
        'name': nameController.text,
        'longitude': longitudeController.text,
        'latitude': latitudeController.text,
        'admin': adminEmailController.text,
        'pricing': pricing,
        'description': descriptionController.text,
        'imageUrl': imageUrl,
        'columns':int.parse(columnController.text),
        'rows':int.parse(rowController.text),
      };
      print(pricing);
      final jsonData = jsonEncode(data);
      print(data);
      try {
        final response = await http.post(
          Uri.parse('${localhost}parking/addParking'),
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $tokenP',
          },
          body: jsonData,
        );
        print(tokenP);
        print('${response.body}');
        if (response.statusCode == 201) {
          final responseData = jsonDecode(response.body);
          final parkingId = responseData['parkingId'];

          if (responseData.containsKey('parkingId')) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Parking added successfully')),
            );
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ParkingDesign(
                  floors: int.parse(floorController.text),
                  columns: int.parse(columnController.text),
                  rows: int.parse(rowController.text),
                  parkingId: parkingId,
                  token: widget.token,
                ),
              ),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Failed to add parking. Parking data not found'),
              ),
            );
          }
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                  'Failed to add parking. ${jsonDecode(response.body)['message']}'),
            ),
          );
        }
      } catch (error) {
        print('Error: $error');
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
                      width: 130,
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
                  height: 10,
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
                      keyboardType: TextInputType.number,
                      obscureText: false,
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
                SizedBox(
                  height: 10,
                ),
                Column(children: [
                  Center(
                    child: Text(
                      'Floor Number',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  MyTextField(
                    height: 20,
                    width: 160,
                    controller: floorController,
                    hintText: 'Floor Number',
                    keyboardType: TextInputType.number,
                    obscureText: false,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter Floor number';
                      }
                      return null;
                    },
                  ),
                ]),
                const SizedBox(
                  height: 20,
                ),
                const Row(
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
                      'Admin Email',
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
                  keyboardType:
                      TextInputType.emailAddress, // Changed to email address
                  controller: adminEmailController,
                  hintText: 'Admin Email', // Updated hint text
                  obscureText: false,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter admin email'; // Updated validation message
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
                      onPressed: () => _addParking(widget.token),
                      // Pass a lambda function
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromRGBO(255, 205, 41, 1),
                        minimumSize: const Size(170, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(10), // Rayon du bouton
                        ),
                      ),
                      child: const Text(
                        'Add Parking Design',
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
        ),
      ),
    );
  }
}
