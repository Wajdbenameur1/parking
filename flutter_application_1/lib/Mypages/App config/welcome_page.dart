// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/Authorization/login_page.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({Key? key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      body: SafeArea(
        child:SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 140.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '  Easy and faster way\n  to park your car',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                    ),
                  ),
                  Text(
                    ' \n    This app will help you Reserve and pay for \n    your is space in few seconds',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height:0), // Ajoute un espace entre le texte et l'image
            Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 100.0, top: 0.0),
                  child: Image.asset(
                    'lib/images/imageVoiture.png',
                    width: 1000,
                    height: 570,
                  ),
                ),
                
                Positioned(
                  left: 35, // Position horizontale du bouton sur l'image
                  top: 400, // Position verticale du bouton sur l'image
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                       context,
                      MaterialPageRoute(builder: (context) => LoginPage()),
                      );

                      // Action à effectuer lorsque le bouton est pressé
                    },
                    style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all<Color>(
                        Color.fromRGBO(255, 205, 41, 0.35),
                      ),
                       minimumSize: MaterialStateProperty.all<Size>(
                        Size(350, 70), // Taille du bouton
                      ),
                      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(0), // Rayon des coins
                        ),
                      ),
                    ),
                    child: Row(
                        children: [
                           // Espace entre l'icône et le texte
                           SizedBox(width:70),
                            Center(
                              child: Text(
                                'Get Started',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                        
                          SizedBox(width:70),
                          Icon(Icons.arrow_forward,
                          color: Colors.white,
                          ),
                          
                        ],
                    
                      ),
                  ),
                  
                  ),
                  
              ],
            ),
          ],
        ),
      ),),
    );
  }
}
