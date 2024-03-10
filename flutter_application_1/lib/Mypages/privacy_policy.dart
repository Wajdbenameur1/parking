import 'package:flutter/material.dart';

class PrivatePolicyPage extends StatefulWidget {
 const PrivatePolicyPage({Key? key}) : super(key: key);

 @override
 State<PrivatePolicyPage> createState() => _PrivatePolicyPageState();
}

class _PrivatePolicyPageState extends State<PrivatePolicyPage> {
 bool receiveSpecialDeals = true;

 @override
 Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        centerTitle: true,
        title: const Text(
          'Manage Privacy',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        toolbarHeight: 70,
        // Removed UnderlineInputBorder as it's not typically used with AppBar
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'We use customer data to improve the experience of our service and show relevant promotions.',
                  style: TextStyle(color: Colors.white, fontSize: 16),),
              ),
              const SizedBox(height: 10), // Add spacing between texts
              _buildParagraph(
                'InParki may share user data (such as hashed emails, phones, or device identifiers) with Facebook and similar platforms to personalize and measure ads and content to create audiences. You can always opt out of receiving these kinds of communications, by deactivating this toggle.',
              ),
              const SizedBox(height: 15), // Add spacing between texts
              Row(
                children: [
                  _buildSpecialDealsText(),
                  
                ],
              ),
            ],
          ),
        ),
      ),
    );
 }

 Widget _buildParagraph(String text) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1), // Transparent color
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
      
    );
 }

 Widget _buildSpecialDealsText() {
    return const Expanded(
      child: Text(
        'Receive special deals and promotions',
        style: TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
 }


}
