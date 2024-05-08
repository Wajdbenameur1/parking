// ignore_for_file: unnecessary_null_comparison, avoid_print, use_build_context_synchronously

import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/Account/account_page.dart';
import 'package:flutter_application_1/Mypages/App%20config/config.dart';
import 'package:flutter_application_1/components/my_textfield.dart';
import 'package:http/http.dart' as http;

class PaymentMethod extends StatefulWidget {
  final String userId;
  final String email;
  final String username;

  const PaymentMethod({
    Key? key,
    required this.userId,
    required this.email,
    required this.username,
  }) : super(key: key);

  @override
  State<PaymentMethod> createState() => _PaymentMethodPageState();
}

class _PaymentMethodPageState extends State<PaymentMethod> {
  late TextEditingController cardHolderController;
  late TextEditingController creditCardNumberController;
  late TextEditingController expirationDateController;
  late TextEditingController cvcController;

  @override
  void initState() {
    super.initState();
    cardHolderController = TextEditingController();
    creditCardNumberController = TextEditingController();
    expirationDateController = TextEditingController();
    cvcController = TextEditingController();
  }

  @override
  void dispose() {
    cardHolderController.dispose();
    creditCardNumberController.dispose();
    expirationDateController.dispose();
    cvcController.dispose();
    super.dispose();
  }

  Future<void> addCreditCard() async {
    String? userId = widget.userId;
    if (userId == null) {
      print('User ID is null');
      return;
    }

    String cardHolder = cardHolderController.text;
    String cardNumber = creditCardNumberController.text;
    String cardExpiry = expirationDateController.text;
    String cardCVC = cvcController.text;

    if (cardHolder.isEmpty) {
      _showSnackBar('Please enter cardholder name');
      return;
    }

    if (cardNumber.isEmpty || cardNumber.length != 16) {
      _showSnackBar('Please enter a valid 16-digit credit card number');
      return;
    }

    if (cardExpiry.isEmpty || !cardExpiry.contains('/') || cardExpiry.length != 5) {
      _showSnackBar('Please enter a valid expiration date (MM/YY)');
      return;
    }

    if (cardCVC.isEmpty || cardCVC.length != 3) {
      _showSnackBar('Please enter a valid 3-digit CVC number');
      return;
    }

    var card = {
      "userId": userId,
      "cardHolder": cardHolder,
      "cardNumber": cardNumber,
      "cardExpiry": cardExpiry,
      "cardCVC": cardCVC,
    };
    var response = await http.post(
      Uri.parse('${localhost}addCard'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(card),
    );

    if (response.statusCode == 201) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Credit Card data added successfully'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MyAccountPage(
            email: widget.email,
            username: widget.username,
            userId: userId,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to add credit card'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        centerTitle: true,
        title: const Text(
          'Add Payment Method',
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
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Row(
                  children: [
                    Text(
                      'Add a new Credit Card:',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                const Row(
                  children: [
                    Text(
                      'To add a new credit card you have to enter the \n following informations :',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 40,
                ),
                const Text(
                  'Card Holder Name:',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                MyTextField(
                  hintText: 'Enter Card Holder Name*',
                  obscureText: false,
                  controller: cardHolderController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter cardholder name ';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                const Text(
                  'Credit/Debit card number:',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                MyTextField(
                  hintText: 'Enter Credit Card Number*',
                  obscureText: false,
                  controller: creditCardNumberController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter credit card number ';
                    }
                    if (value.length != 16) {
                      return 'Please enter a valid 16-digit credit card number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Expiration date (MM/YY):',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          MyTextField(
                            hintText: 'MM/YY',
                            obscureText: false,
                            controller: expirationDateController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please Enter Expiration Date';
                              }
                              if (!value.contains('/') || value.length != 5) {
                                return 'Please enter a valid expiration date (MM/YY)';
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 1,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'CVC:',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          MyTextField(
                            hintText: 'Enter CVC*',
                            obscureText: false,
                            controller: cvcController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please Enter CVC Number';
                              }
                              if (value.length != 3) {
                                return 'Please enter a valid 3-digit CVC number';
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        'Go back',
                        style: TextStyle(
                          color: Color.fromRGBO(255, 205, 41, 1),
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: addCreditCard,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        minimumSize: const Size(150, 40),
                      ),
                      child: const Text(
                        'Add',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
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
