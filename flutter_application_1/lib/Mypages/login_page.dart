import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/signup_page.dart';
import 'package:flutter_application_1/components/my_button.dart';
import 'package:flutter_application_1/components/my_textfield.dart';
import 'package:flutter_application_1/components/square_tile.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});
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
        child: Column(
          children: [
             const SizedBox(
              height: 50,
            ),
            // Text login
            const Center(
              child: Text(
                'Log in',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(
              height: 90,
            ),
            // Email
            MyTextField(
              controller: emailController,
              hintText: 'Email address or phone number',
              obscureText: false,
            ),
            const SizedBox(
              height: 30,
            ),
            // Password
            MyTextField(
              controller: passwordController,
              hintText: 'Password',
              obscureText: true,
            ),
            const SizedBox(height: 16,),
            // Forgot password
            const Padding(
              padding:  EdgeInsets.symmetric(horizontal: 25.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Forgot Password?',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40,),
            // Log in button
            MyButton(
              onTop: logUserIn,
              text:'Log In'
            ),
            const SizedBox(height: 25,),
            // Line
            const Padding(
              padding:  EdgeInsets.symmetric(horizontal: 25.0),
              child: Row(
                children: [
                  Expanded(
                    child: Divider(
                      thickness: 1.3,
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
                      thickness: 1.3,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            // Facebook Button
            const SquareTile(imagePath: 'lib/images/facebook.png'),
            // Google Button
            const SquareTile(imagePath: 'lib/images/google.png'),
            // Instagram Button
            const SquareTile(imagePath: 'lib/images/instagram.png'),
            const SizedBox(height: 25,),
            // Sign Up Button
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SignUp()),
                );
              },
              child:  const Text('Sign Up'),
            ),
          ],
        ),
      ),
    );
  }
}
