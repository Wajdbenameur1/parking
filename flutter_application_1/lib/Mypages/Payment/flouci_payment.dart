// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/Tickets/ticketdesign.dart';
import 'package:webview_flutter/webview_flutter.dart';

class FlouciPage extends StatelessWidget {
  final String paymentUrl;
  final String paymentStatus;

  const FlouciPage({Key? key, required this.paymentUrl, required this.paymentStatus}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flouci Payment'),
      ),
      body: WebView(
        initialUrl: paymentUrl,
        javascriptMode: JavascriptMode.unrestricted,
        onPageFinished: (url) {
          print('Page finished loading: $url');
          if (url.contains('success')) {
            // Handle success within the app
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => TicketDesignPage(), // Replace with your success page
              ),
            );
          } else if (url.contains('fail')) {
            // Handle failure within the app
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Payment failed'),
              ),
            );
          }
        },
      ),
    );
  }
}
