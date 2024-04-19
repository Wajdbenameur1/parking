import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class FlouciPaymentService {
  static Future<Map<String, dynamic>> generatePayment({
    required String appToken,
    required String appSecret,
    required double amount,
    required String successLink,
    required String failLink,
    required String developerTrackingId,
    bool acceptCard = true,
    int sessionTimeoutSecs = 1200,
  }) async {
    final url = Uri.parse('https://developers.flouci.com/api/generate_payment');

    final body = jsonEncode({
      'app_token': appToken,
      'app_secret': appSecret,
      'amount': amount,
      'success_link': successLink,
      'fail_link': failLink,
      'developer_tracking_id': developerTrackingId,
      'accept_card': acceptCard,
      'session_timeout_secs': sessionTimeoutSecs,
    });

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
      body: body,
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to generate payment');
    }
  }
}

class FlouciPaymentPage extends StatefulWidget {
  @override
  _FlouciPaymentPageState createState() => _FlouciPaymentPageState();
}

class _FlouciPaymentPageState extends State<FlouciPaymentPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flouci Payment'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            try {
              final result = await FlouciPaymentService.generatePayment(
                appToken: '<APP_TOKEN>',
                appSecret: '<APP_SECRET>',
                amount: 100.0,
                successLink: 'https://example.website.com/success',
                failLink: 'https://example.website.com/fail',
                developerTrackingId: '<your_internal_tracking_id>',
              );
              
              // Récupérer le lien de paiement depuis le résultat et rediriger l'utilisateur
              final paymentLink = result['result']['link'];
              if (paymentLink != null && paymentLink is String) {
                // Naviguer vers la page de paiement Flouci
                // Vous pouvez utiliser une WebView ou ouvrir le lien dans le navigateur
              }
            } catch (e) {
              print('Error: $e');
              // Gérer les erreurs
            }
          },
          child: Text('Pay with Flouci'),
        ),
      ),
    );
  }
}
