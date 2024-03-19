// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/account_page.dart';
import 'package:flutter_application_1/Mypages/welcome_page.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
     const MyApp(),
 );

}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: WelcomePage(),
        
          
        );
  }
}
