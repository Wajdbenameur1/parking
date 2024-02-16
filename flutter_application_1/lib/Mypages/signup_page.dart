import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/login_page.dart';
import 'package:flutter_application_1/components/my_button.dart';
import 'package:flutter_application_1/components/my_textfield.dart';
import 'package:flutter_application_1/components/square_tile.dart';

class SignUp extends StatelessWidget {
  SignUp({Key? key}) : super(key: key);

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void logUserIn() {
    // Implement your login logic here
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                const Padding(
                  padding: EdgeInsets.all(10),
          
                  child: Text(
                    'Sign up',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children:[
                    const SizedBox(height: 70),
                MyTextField(
                  controller: emailController,
                  hintText: 'Email address or phone number',
                  obscureText: false,
                ),
                  const SizedBox(height: 30),
                MyTextField(
                  controller: passwordController,
                  hintText: 'Password',
                  obscureText: false,
                ),
                  const SizedBox(height: 30),
                MyTextField(
                  controller: passwordController,
                  hintText: 'Re-Password',
                  obscureText: false,
                ),
                  const SizedBox(height: 30),
                MyButton(
                  onTop: logUserIn,
                  text:'Sign Up'
                ),
                ],
                ),
                  const SizedBox(height: 30),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Divider(
                          thickness: 1.5,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        '   OR   ',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                      Expanded(
                        child: Divider(
                          thickness: 1.5,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                  const SizedBox(height: 30),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child:Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                  SquareTile(imagePath: 'lib/images/facebook.png'),
                  SquareTile(imagePath: 'lib/images/google.png'),
                  SquareTile(imagePath: 'lib/images/instagram.png'),
                  ],)
                ),
                  const SizedBox(height: 10),
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Already have an acount?',style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.bold),),
                
              TextButton(
              onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginPage()),
                  );
                },
                child:const Text(
                    'Log In',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
              ),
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
