import 'package:flutter/material.dart';

<<<<<<< HEAD

class paymentMethod extends StatefulWidget {
  const paymentMethod({Key? key}) : super(key: key);
=======
class PaymentMethod extends StatefulWidget {
  const PaymentMethod({Key? key}) : super(key: key);
>>>>>>> 2012cb073d50ca87d0d3daf6de1328b0cda0162c

  @override
  State<PaymentMethod> createState() => _PaymentMethodPageState();
}

// ignore: camel_case_types
class _PaymentMethodPageState extends State<PaymentMethod> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        centerTitle: true,
        title: const Text(
          'My account',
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
    );
  }
}
