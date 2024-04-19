// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';

class VerifyFreeLicensePage extends StatelessWidget {
  const VerifyFreeLicensePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Vérifier la Licence Gratuite'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Entrez l\'ID de l\'administrateur pour vérifier la licence gratuite :',
              style: TextStyle(fontSize: 16.0),
            ),
            SizedBox(height: 20.0),
            TextFormField(
              decoration: InputDecoration(labelText: 'ID de l\'administrateur'),
            ),
            SizedBox(height: 20.0),
            ElevatedButton(
              onPressed: () {
                // Logique de vérification de la licence gratuite
                // Envoyer l'ID de l'administrateur à l'API backend pour vérification
                // Afficher le résultat de la vérification
              },
              child: Text('Vérifier la licence gratuite'),
            ),
          ],
        ),
      ),
    );
  }
}
