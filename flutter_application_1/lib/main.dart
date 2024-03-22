// ignore_for_file: unused_import, prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/account_page.dart';
import 'package:flutter_application_1/Mypages/home_page.dart';
import 'package:flutter_application_1/Mypages/login_page.dart';
import 'package:flutter_application_1/Mypages/welcome_page.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences prefs = await SharedPreferences.getInstance();
  runApp(MyApp(token: prefs.getString('token'),));

}

class MyApp extends StatelessWidget {
  final token;
  const MyApp({@required this.token,Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: WelcomePage(),
        //(token != null && JwtDecoder.isExpired(token) == false )?HomePage(token: token):const WelcomePage()
    );
  }
}
