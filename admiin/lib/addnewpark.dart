// ignore_for_file: use_build_context_synchronously, avoid_print

import 'dart:convert';
import 'dart:io';

import 'package:admiin/components/mytextfield_page.dart';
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
    TextEditingController addressController = TextEditingController();
    TextEditingController placesController = TextEditingController();
    TextEditingController pricesController = TextEditingController();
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
  Future<void> _addParking() async {
    // Vérifier si le formulaire est valide
    if (_formKey.currentState!.validate()) {
      // Créer un objet contenant les données du formulaire
      final data = {
        'name': nameController.text,
        'address': addressController.text,
        'places': int.parse(placesController.text),
        'price': double.parse(pricesController.text),
        'description': descriptionController.text,
        // Ajouter l'URL de l'image si nécessaire
      };

      // Convertir l'objet en JSON
      final jsonData = jsonEncode(data);

      try {
        // Envoyer la requête HTTP POST au serveur
        final response = await http.post(
          Uri.parse('http://your-server-url/api/addParking'),
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
          },
          body: jsonData,
        );

        // Vérifier le code de statut de la réponse
        if (response.statusCode == 201) {
          // Afficher un message de succès à l'utilisateur
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Parking added successfully')),
          );
        } else {
          // Afficher un message d'erreur à l'utilisateur
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to add parking')),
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
      body:SafeArea(child:SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column
          (children: [
          const SizedBox(height: 50,),
          const Row(
            children: [
              SizedBox(width: 30,),
              Text('Parking Name',
              style: TextStyle(color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
              ),
              ),
            ],
          ),
          const SizedBox(height: 10,),
          MyTextField(
            height: 20,        
            width:400,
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
          const SizedBox(height: 20,),
          const Row(
            children: [
              SizedBox(width: 30,),
              Text('Address',
              style: TextStyle(color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
              ),
              ),
            ],
          ),
          const SizedBox(height: 10,),
          MyTextField(
            keyboardType: TextInputType.text,
            height: 20,
            width:400,
            controller: addressController,
            hintText: 'Parking Address',
            obscureText: false,
            validator: (value) {
            if (value == null || value.isEmpty) {
            return 'Please enter parking Address';
            }
              return null;
            },
          ),
          const SizedBox(height: 20,),
          const Row(
            children: [
              Row(
                children: [
                  SizedBox(width: 30,),
                  Text('Places Number',
                  style: TextStyle(color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  ),
                  ),
                ],
              ),
              SizedBox(width: 100,),
              Text('Price/H',
                  style: TextStyle(color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  ),
                  ),
            ],
          ),
          const SizedBox(height: 10,),
          Row(
            children: [
              MyTextField(
                height: 20,
                width:160,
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
                width:160,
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
          const SizedBox(height: 20,),
            const Row(
                children: [
                  SizedBox(width: 30,),
                  Text('Description',
                  style: TextStyle(color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  ),
                  ),
                ],
              ),
              const SizedBox(height: 10,),
              Container(
                  width: 360,
                  height: 200,
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(51, 81, 65, 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: TextField(
                    maxLines: null,
                    controller: descriptionController, // Permet d'avoir un champ de texte multiligne
                    decoration: const InputDecoration(
                      hintText: 'Description',
                      hintStyle: TextStyle(color: Colors.grey),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(8),
                      
                    ),
                    
                  ),
              ),
              const SizedBox(height: 30,),

              
              Row(
                children: [
                  const SizedBox(width: 20,),

                  ElevatedButton.icon(
                   onPressed: _selectImage,
                   
                    icon: const Icon(Icons.photo_camera,color: Colors.white,),
                    label: const Text('Select Image',style: TextStyle(color: Colors.white),),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromRGBO(51, 81, 65, 1),
                      shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10), // Rayon du bouton
                       ),
                       minimumSize: const Size(170, 50),
                    ),
                     ),

                  const SizedBox(width: 10,),
                  ElevatedButton(onPressed: _addParking,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromRGBO(255, 205, 41, 1),
                    minimumSize: const Size(170, 50),
                    shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10), // Rayon du bouton
                     ),
                  ),
                   child: const Text('Add Parking',
                   style: TextStyle(color: Colors.black,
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
      ))
        
      
    );
  }
}
