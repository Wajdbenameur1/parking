
// ignore_for_file: avoid_print, use_build_context_synchronously

import 'dart:convert';
import 'package:flutter_application_1/Mypages/Account/account_page.dart';
import 'package:flutter_application_1/Mypages/App%20config/config.dart';

import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:flutter_application_1/components/my_textfield.dart';

class EditAccountPage extends StatefulWidget {
  final String email;
  final String userId;

  const EditAccountPage({Key? key, required this.email, required this.userId})
      : super(key: key);

  @override
  State<EditAccountPage> createState() => _EditAccountPageState();
}

class _EditAccountPageState extends State<EditAccountPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  late String userId= widget.userId;

  Future<void> updateUserInformation() async {
    if (_formKey.currentState!.validate()) {
      var usernewinfo = {
        'email': widget.email,
        'username': firstNameController.text + lastNameController.text,
        'numtel': phoneNumberController.text,
        'newEmail': emailController.text,
        'newPassword': passwordController.text,
      };
      var response = await http.put(
        Uri.parse('${localhost}update'),
        body: jsonEncode(usernewinfo),
        headers: {
          'Content-Type': 'application/json',
          // Ajouter d'autres en-têtes si nécessaire (par exemple, token d'authentification)
        },
      );

      // Traiter la réponse du serveur
      if (response.statusCode == 200) {
        print("update avec succes");
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => MyAccountPage(
                      email: emailController.text,
                      username:
                      firstNameController.text + lastNameController.text,
                      userId: userId,
                    )));
      } else {
        print("erreur");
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
          'Edit Account',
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
                const Row(
                  children: [
                    SizedBox(
                      width: 30,
                      height: 80,
                    ),
                    Text(
                      'Personal Information:',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 15,
                ),
                const Row(
                  children: [
                    SizedBox(width: 30),
                    Text(
                      'First Name ',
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
                  hintText: 'Name',
                  controller: firstNameController,
                  obscureText: false,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your First Name';
                    }
                    return null;
                  },
                ),
                const SizedBox(
                  height: 10,
                ),
                const Row(
                  children: [
                    SizedBox(width: 30),
                    Text(
                      'Last Name ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                MyTextField(
                  hintText: 'Surname',
                  controller: lastNameController,
                  obscureText: false,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your surname';
                    }
                    return null;
                  },
                ),
                const SizedBox(
                  height: 10,
                ),
                const Row(
                  children: [
                    SizedBox(width: 30),
                    Text(
                      'Numéro de télèphone ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                MyTextField(
                    hintText: '+216 88888888',
                    controller: phoneNumberController,
                    obscureText: false,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your phone number';
                      }
                      return null;
                    }),
                const SizedBox(
                  height: 10,
                ),
                const Row(
                  children: [
                    SizedBox(width: 30),
                    Text(
                      'Adresse Email ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                MyTextField(
                  hintText: 'NameSurname@gmail.com',
                  controller: emailController,
                  obscureText: false,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email adress ';
                    }
                    return null;
                  },
                ),
                const SizedBox(
                  height: 10,
                ),
                const Row(
                  children: [
                    SizedBox(width: 30),
                    Text(
                      'Password',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                MyTextField(
                  hintText: '*********',
                  controller: passwordController,
                  obscureText: false,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email adress ';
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
                    ElevatedButton(
                      onPressed: updateUserInformation,

                      // ignore: sort_child_properties_last
                      child: const Text(
                        'Save Changes',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        minimumSize: const Size(100, 50),
                      ),
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    ElevatedButton(
                      onPressed: () {
                        firstNameController.clear();
                        lastNameController.clear();
                        phoneNumberController.clear();
                        emailController.clear();
                        passwordController.clear();
                      },
                      // ignore: sort_child_properties_last
                      child: const Text(
                        'Discard',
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
                        minimumSize: const Size(175, 50),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
