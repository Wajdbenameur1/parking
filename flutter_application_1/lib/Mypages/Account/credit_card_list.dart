// ignore_for_file: avoid_print, unused_import, non_constant_identifier_names, unnecessary_string_interpolations

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/Account/account_page.dart';
import 'package:flutter_application_1/Mypages/App%20config/config.dart';
import 'package:flutter_application_1/Mypages/App%20config/network_utils.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class CreditCardList extends StatefulWidget {
  final String userId;
  const CreditCardList({Key? key, required this.userId}) : super(key: key);

  @override
  State<CreditCardList> createState() => _CreditCardListPageState();
}

class _CreditCardListPageState extends State<CreditCardList> {
  List<Map<String, dynamic>> CreditCard = [];
  String? userId;

  @override
  void initState() {
    super.initState();
    fetchUserCreditCard();
  }

  Future<void> fetchUserCreditCard() async {
    try {
      /*  final response = await http.get(
        Uri.parse('http://$localIpAddress:3000/get-vehicle?userId=${widget.userId}'),
        headers: {"Content-Type": "application/json"},
      );*/
      final response = await http.get(
        Uri.parse('${localhost}getCard?userId=${widget.userId}'),
        headers: {"Content-Type": "application/json"},
      );
      if (response.statusCode == 200) {
        setState(() {
          CreditCard = List<Map<String, dynamic>>.from(
              json.decode(response.body)['payment']);
        });
        print('${response.body}');
      } else {
        print('Failed to load Credit Card: ${response.statusCode}');
      }
    } catch (error) {
      print('Failed to load Credit Card: $error');
    }
  }

  Future<void> deleteCreditCard(String cardNumber) async {
    try {
      final response = await http.delete(
        Uri.parse(
            '${localhost}deleteCard?userId=${widget.userId}&cardNumber=$cardNumber'),
        headers: {"Content-Type": "application/json"},
      );
      if (response.statusCode == 200) {
        fetchUserCreditCard();
      } else {
        print('Failed to delete credit card: ${response.statusCode}');
      }
    } catch (error) {
      print('Failed to delete credit card: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        centerTitle: true,
        title: const Text(
          'Credit Card List',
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
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 50),
              for (var creditCard in CreditCard) ...[
                buildCreditCardContainer(creditCard),
                const SizedBox(
                    height:
                        20), // Ajouter un espace de 20 pixels entre les conteneurs
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCreditCardContainer(Map<String, dynamic> creditCard) {
    return GestureDetector(
      onTap: () {
        _showDeleteDialog(creditCard['cardNumber']);
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 400,
            height: 90,
            decoration: BoxDecoration(
              color: const Color.fromRGBO(51, 81, 69, 1),
              borderRadius: BorderRadius.circular(8.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  spreadRadius: 1,
                  blurRadius: 3,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                const SizedBox(
                  width: 20,
                ),
                const Icon(
                  Icons.credit_card,
                  weight: 35,
                ),
                const SizedBox(width: 1),
                Expanded(
                  child: Center(
                    child: Text(
                      creditCard['cardNumber'].toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showDeleteDialog(String cardNumber) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Credit Card'),
          content: Text(
              'Are you sure you want to delete the Credit Card with number $cardNumber?'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                deleteCreditCard(cardNumber);
                Navigator.of(context).pop();
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }
}
