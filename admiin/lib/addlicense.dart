// ignore_for_file: use_build_context_synchronously, avoid_print, avoid_unnecessary_containers

import 'dart:convert';

import 'package:admiin/components/mytextfield_page.dart';
import 'package:admiin/config.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AddLicense extends StatefulWidget {
  const AddLicense({super.key});

  @override
  State<AddLicense> createState() => _AddLicenseState();
}

class _AddLicenseState extends State<AddLicense> {
  final _formKey = GlobalKey<FormState>();
  String _selectedOption = 'Free License';
  final List<String> _options = ['Free License', 'Paid license'];
  String _selectedOptionP = 'Monthly';
  final List<String> _optionsP = ['Monthly', 'Annual'];
  String _selectedOptionU = 'Supervisor';
  final List<String> _optionsU = ['Supervisor', 'Admin'];
  final TextEditingController _licenseNameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  Future<void> _addLicense() async {
    if (_formKey.currentState!.validate()) {
      var license = {
        'name': _licenseNameController.text,
        'type': _selectedOption,
        'user': _selectedOptionU,
        'price': _priceController.text,
        'period': _selectedOptionP,
        'description': _descriptionController.text,
      };
      

    final jsonData = jsonEncode(license);

      try {
        // Envoyer la requête HTTP POST au serveur
        final response = await http.post(
          Uri.parse('${localhost}license/addlicenses'),
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
          },
          body: jsonData,
        );

        // Vérifier le code de statut de la réponse
        if (response.statusCode == 201) {
          // Afficher un message de succès à l'utilisateur
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('License added successfully')),
          );
        } else {
          // Afficher un message d'erreur à l'utilisateur
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('License to add parking')),
          );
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
          backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
          centerTitle: true,
          title: const Text(
            'Add License',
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
                        padding: const EdgeInsets.all(16.0),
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
                        padding: const EdgeInsets.all(16.0),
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
                      onPressed: _addLicense,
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