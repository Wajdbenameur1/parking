import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/Park/booking.dart';
import 'package:flutter_application_1/Mypages/Park/text.dart';
import 'package:flutter_application_1/Mypages/Payment/per_day_page.dart';
import 'package:flutter_application_1/Mypages/Tickets/ticketdesign.dart';
import 'package:webview_flutter/webview_flutter.dart';

class FlouciPage extends StatefulWidget {
  final String paymentUrl;
  final String paymentStatus;
  final double latitude;
  final double longitude;
  final double userlatitude;
  final double userlongitude;
  final String parkingId;
  final String userId;
  final dynamic token;
  final List<List<List<bool>>> parkingData;
  final String selectedMethod;
  final String selectedPlate;
  final double? money;
  final DateTime? arrivalDate;
  final DateTime? departureDate;
  final String? parkingName;
  final ParkingPlace? selectedPlace;

  FlouciPage({
    Key? key,
    required this.paymentUrl,
    required this.paymentStatus,
    required this.latitude,
    required this.longitude,
    required this.userlatitude,
    required this.userlongitude,
    required this.parkingId,
    required this.userId,
    required this.parkingData,
    required this.selectedMethod,
    required this.selectedPlate,
    required this.money,
    required this.arrivalDate,
    required this.departureDate,
    required this.token,
    required this.parkingName,
    this.selectedPlace,
  }) : super(key: key);

  @override
  _FlouciPageState createState() => _FlouciPageState();
}

class _FlouciPageState extends State<FlouciPage> {
  bool _isLoading = true;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_isLoading) {
          // Prevent popping the page while still loading
          return false;
        } else {
          return true;
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Flouci Payment'),
        ),
        body: Stack(
          children: [
            WebView(
              initialUrl: widget.paymentUrl,
              javascriptMode: JavascriptMode.unrestricted,
              onPageFinished: (url) {
                print('Page finished loading: $url');
                setState(() {
                  _isLoading = false;
                });
                if (url.contains('success')) {
                  // Handle success within the app
                  Navigator.pushReplacement(
                    context,
                   MaterialPageRoute(
                      builder: (context) => TicketDesignPage(
                        selectedMethod: widget.selectedMethod,
                        selectedPlate: widget.selectedPlate,
                        money: widget.money,
                        arrivalDate: widget.arrivalDate,
                        departureDate: widget.departureDate,
                        latitude: widget.latitude,
                        longitude: widget.longitude,
                        userlatitude: widget.userlatitude,
                        userlongitude: widget.userlongitude,
                        token: widget.token,
                        selectedPlace: widget.selectedPlace, parkingId: widget.parkingId,
                      ),
                   ),
                    
                  );
                } else if (url.contains('fail')) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text(
                      'Your payment was not successful. Please try again later.'),
                  ));
                  Navigator.pop(context); // Go back to the previous page
                }
              },
            ),
            if (_isLoading)
              Container(
                color: Colors.black.withOpacity(0.5),
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
          ],
        ),
      ),
    );
  }
}