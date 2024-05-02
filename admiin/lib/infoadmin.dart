

// ignore_for_file: avoid_print, use_build_context_synchronously

import 'package:admiin/components/mytextfield_page.dart';
import 'package:admiin/config.dart';
import 'package:admiin/floucipayment.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Infoadmin extends StatefulWidget {
  final String userId;
  const Infoadmin({super.key, required this.userId});

  @override
  State<Infoadmin> createState() => _InfoadminState();
}

class _InfoadminState extends State<Infoadmin> {
  final _formKey = GlobalKey<FormState>();
  late String userId;
  final TextEditingController NameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController entrepriseController = TextEditingController();
  final TextEditingController postalController = TextEditingController();
  final TextEditingController jobController = TextEditingController();
  @override
  void initState() {
    super.initState();
    userId = widget.userId;
  }

  // Fonction pour mettre à jour les informations du superviseur
  Future<void> updateSupervisorInfo(String userId) async {
    // Construire le corps de la requête avec les données actuellement saisies
    Map<String, String> body = {
      'name': NameController.text,
      'telephone': phoneController.text,
      'entreprise': entrepriseController.text,
      'postcode': postalController.text,
      'job': jobController.text,
    };

    // Effectuer la requête HTTP POST vers votre serveur Node.js
    try {
      var response = await http.post(
        Uri.parse('${localhost}admins/update/$userId'),
        body: body,
      );

      // Vérifier la réponse
      if (response.statusCode == 200) {
        print('success');
        Navigator.push(context,MaterialPageRoute(builder: (context) => FlouciPaymentPage()),);
          
      } else {
        print('Echec');
      }
    } catch (e) {
      print(e);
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
          'Admin Info',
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
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(
                height: 60,
              ),
              const Row(
                children: [
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    'Name and LastName',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              MyTextField(
                
                height: 20,
                width: 400,
                controller: NameController,
                keyboardType: TextInputType.text,
                hintText: 'Name & LastName',
                obscureText: false,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name and your lastname';
                  }
                  return null;
                },
              ),
              const SizedBox(
                height: 30,
              ),
              const Row(
                children: [
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    'Telephone Number',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              MyTextField(
                
                height: 20,
                width: 400,
                controller: phoneController,
                keyboardType: TextInputType.text,
                hintText: 'Telephone Number',
                obscureText: false,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your telephone number';
                  }
                  return null;
                },
              ),
              const SizedBox(
                height: 30,
              ),
              const Row(
                children: [
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    'Entreprise',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              MyTextField(
            
                height: 20,
                width: 400,
                keyboardType: TextInputType.text,
                controller: entrepriseController,
                hintText: 'Entreprise',
                obscureText: false,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter entreprise';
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
                        'Postal Code',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: 110,
                  ),
                  Text(
                    'Job Post',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                children: [
                  MyTextField(
                  
                    height: 20,
                    width: 160,
                    hintText: 'Postal Code',
                    controller: postalController,
                    obscureText: false,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your job post';
                      }
                      return null;
                    },
                  ),
                  MyTextField(
                  
                    height: 20,
                    width: 160,
                    hintText: 'Job Post',
                    controller: jobController,
                    keyboardType: TextInputType.text,
                    obscureText: false,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter postal code';
                      }
                      return null;
                    },
                  ),
                ],
              ),
              const SizedBox(
                height: 40,
              ),
              ElevatedButton(
                onPressed: () {
                  updateSupervisorInfo(userId);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromRGBO(255, 205, 41, 1),
                  minimumSize: const Size(170, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10), // Rayon du bouton
                  ),
                ),
                child: const Text(
                  'BUY NOW',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}