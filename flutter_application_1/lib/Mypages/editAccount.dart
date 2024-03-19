// fontWeight: FontWeight.bold,ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:flutter_application_1/components/my_textfield.dart';

class EditAccountPage extends StatefulWidget {
  const EditAccountPage({Key? key}) : super(key: key);

  @override
  State<EditAccountPage> createState() => _EditAccountPageState();
}

class _EditAccountPageState extends State<EditAccountPage> {
  final _formKey = GlobalKey<FormState>();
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
                  height:15,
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
                    obscureText: false,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your phone number';
                      }
                      return null;
                    }
                    ),
                    const SizedBox(height: 10,),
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
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email adress ';
                    }
                    return null;
                  },
                ),
                  const SizedBox(height: 10,),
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
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email adress ';
                    }
                    return null;
                  },
                ),
                const SizedBox( height: 40,),
                Row(
                  children: [
                    const SizedBox(width: 20,),
                    ElevatedButton(
                     onPressed: () {
                    
                     },
                    // ignore: sort_child_properties_last
                    child: const Text('Save Changes',
                    style: TextStyle(color: Colors.white,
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
                    const SizedBox(width: 20,),
                    ElevatedButton(
                     onPressed: () {
                    
                     },
                    // ignore: sort_child_properties_last
                    child: const Text('Discard',
                    style: TextStyle(color: Colors.white,
                    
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
