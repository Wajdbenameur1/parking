// ignore_for_file: use_build_context_synchronously, avoid_print

import 'dart:convert';
import 'package:admiin/config.dart';
import 'package:http/http.dart' as http;
import 'package:admiin/components/mytextfield_page.dart';
import 'package:flutter/material.dart';

class ModifyLicense extends StatefulWidget {
  final String licenseId;

  const ModifyLicense({Key? key, required this.licenseId}) : super(key: key);

  @override
  State<ModifyLicense> createState() => _ModifyLicenseState();
}

class _ModifyLicenseState extends State<ModifyLicense> {
  final _formKey = GlobalKey<FormState>();
  String _selectedOption = 'Free License';
  final List<String> _options = ['Free License', 'Paid license'];
  String _selectedOptionP = 'Monthly';
  final List<String> _optionsP = ['Monthly', 'Annual'];
  String _selectedOptionU ='Supervisor';
  final List<String> _optionsU = ['Supervisor', 'Admin'];
  TextEditingController _licenseNameController = TextEditingController();
  TextEditingController _priceController = TextEditingController();
  TextEditingController _descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchLicenseInfo(widget.licenseId);
  }

  void fetchLicenseInfo(String licenseId) async {
    final response = await http.get(Uri.parse(
        '${localhost}license/$licenseId')); // Utilisez l'ID dans l'URL de la requête
    if (response.statusCode == 200) {
      final dynamic parsed = jsonDecode(response.body);
      final license = License.fromJson(parsed);
      setState(() {
        _licenseNameController.text = license.name;
        _selectedOption = license.type;
        _selectedOptionP = license.period;
        _selectedOptionU = license.user;
        _priceController.text = license.price.toString();
        _descriptionController.text = license.description;
      });
    } else {
      throw Exception('Failed to load parking information');
    }
  }

  void _modifyLicense() async {
    if (_formKey.currentState!.validate()) {
      try {
        // Récupérer les données modifiées depuis les contrôleurs
        String name = _licenseNameController.text;
        double price = double.parse(_priceController.text);
        String description = _descriptionController.text;

        // Créer un objet JSON contenant les données modifiées
        Map<String, dynamic> modifiedData = {
          'name': name,
          'type': _selectedOption,
          'period': _selectedOptionP,
          'user': _selectedOptionU,
          'price': price,
          'description': description,
        };

        // Convertir l'objet JSON en chaîne JSON
        String jsonBody = jsonEncode(modifiedData);

        // Envoyer les données modifiées au serveur
        final response = await http.put(
          Uri.parse('${localhost}parking/${widget.licenseId}'),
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
                      'License Name',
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
                  hintText: 'License Name',
                  obscureText: false,
                  controller: _licenseNameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter License Name';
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
                          'Type:',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 160,
                    ),
                    Text(
                      'User',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      child: Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Row(
                          children: <Widget>[
                            const SizedBox(
                              width: 17,
                            ),
                            DropdownButton<String>(
                              value: _selectedOption,
                              onChanged: (String? newValue) {
                                setState(() {
                                  _selectedOption = newValue ?? '';
                                });
                              },
                              items: _options.map<DropdownMenuItem<String>>(
                                  (String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(
                                    value,
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    Container(
                      child: Row(
                        children: <Widget>[
                          const SizedBox(
                            width: 10,
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                          DropdownButton<String>(
                            value: _selectedOptionU,
                            onChanged: (String? newValue) {
                              setState(() {
                                _selectedOptionU = newValue ?? '';
                              });
                            },
                            items: _optionsU
                                .map<DropdownMenuItem<String>>((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(
                                  value,
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ],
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
                          'Price',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 160,
                    ),
                    Text(
                      'Period',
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
                      controller: _priceController,
                      height: 20,
                      width: 160,
                      hintText: 'Price',
                      obscureText: false,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter Places Number';
                        }
                        return null;
                      },
                    ),
                    Container(
                      child: Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Row(
                          children: <Widget>[
                            DropdownButton<String>(
                              value: _selectedOptionP,
                              onChanged: (String? newValue) {
                                setState(() {
                                  _selectedOptionP = newValue ?? '';
                                });
                              },
                              items: _optionsP.map<DropdownMenuItem<String>>(
                                  (String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(
                                    value,
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ],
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
                    decoration: const InputDecoration(
                      hintText: 'Description',
                      hintStyle: TextStyle(color: Colors.grey),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(8),
                    ),
                    controller: _descriptionController,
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
                    const SizedBox(
                      width: 10,
                    ),
                    ElevatedButton(
                      onPressed: _modifyLicense,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromRGBO(255, 205, 41, 1),
                        minimumSize: const Size(170, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(10), // Rayon du bouton
                        ),
                      ),
                      child: const Text(
                        'Add License',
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

class License {
  final String id;
  final String name;
  final String type;
  final String period;
  final String user;
  final int price;
  final String description;

  License(
      {required this.id,
      required this.name,
      required this.type,
      required this.period,
      required this.user,
      required this.price,
      required this.description});

  factory License.fromJson(Map<String, dynamic> json) {
    return License(
      id: json['_id'] != null ? json['_id'] as String : '',
      name: json['name'] != null ? json['name'] as String : '',
      type: json['type'] != null ? json['type'] as String : '',
      period: json['period'] != null ? json['period'] as String : '',
      user: json['user'] != null ? json['user'] as String : '',
      price: json['price'] != null ? json['price'] as int : 0,
      description: json['description'] != null ? json['description'] as String : '',

    );
  }
}
