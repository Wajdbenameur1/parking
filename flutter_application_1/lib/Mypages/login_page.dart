// ignore_for_file: use_key_in_widget_constructors, prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/signup_page.dart';
import 'package:flutter_application_1/components/my_button.dart';
import 'package:flutter_application_1/components/my_textfield.dart';
import 'package:flutter_application_1/components/square_tile.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});
  final emailController = TextEditingController();
  final passwaordController = TextEditingController();
  void logUserIn(){

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(30, 53, 47, 1),
      body: SafeArea(
        child:SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 50,
              ),
              //text login
              Center(
                child: Text(
                  'Log in',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(
                height: 90,
              ),
              //Email
              MyTextField(
                controller: emailController,
                hintText: 'Email adresse or phone number', 
                obscureText: false, validator: (value) { 
                  if (value!.isEmpty) {
                          return 'Please Re-enter your password';
                        }
                        return null;
                 },),
              SizedBox(
                height: 30,
              ),
              // password
              MyTextField(
                controller: passwaordController,
                hintText: 'Password', 
                obscureText: true, validator: (value) { 
                  if (value!.isEmpty) {
                          return 'Please Re-enter your password';
                        }
                        return null;
                 },
              ),
              SizedBox(height:16,),
              // forgot password
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('Forgot Password?',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    ),
                  ],
                ),
              ),
              SizedBox(height:40,),
              //log in button
              MyButton(
                onPressed: () {
                          Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => LoginPage()
                          ),
                          );
                },
                text:'Log In',
              ),
              SizedBox(height: 25,),
            //ligne
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal:25.0),
                  child: Row(
                    children: [
                      Expanded(child:
                      Divider(
                        thickness:1.3,
                        color: Colors.white,
                      ),
                      ),
                      Text('   OR   ',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                      ),
                      ),
                      Expanded(child:
                      Divider(
                        thickness:1.3,
                        color: Colors.white,
                      ),
                      ),
                    ],
                  ),
                  
          
                ),
                SizedBox(height: 40,),
              // social media button
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    SquareTile(imagePath:'lib/images/facebook.png'),
                    SizedBox(width: 30,),
                    SquareTile(imagePath:'lib/images/google.png'),
                    SizedBox(width: 30,),
                    SquareTile(imagePath:'lib/images/instagram.png'),
                  ],
                ),
                SizedBox(height: 20,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("You don't have an account?",
                    style:TextStyle(
                      color:Colors.white,
                        fontSize: 17,
                    ),
                    ),
                    GestureDetector(
                      onTap:(){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>SignUp()),
                    );
          
                      },
                    child:Text(' Sign Up',
                    style:TextStyle(
                      color:Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                
                    ),
                    ),
                    ),
                  ],
                ),
                
            ],
          ),
        ),
      ),
    );
  }
}
