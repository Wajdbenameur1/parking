// ignore_for_file: use_build_context_synchronously, unnecessary_null_comparison, avoid_print, unnecessary_string_interpolations, sized_box_for_whitespace, library_private_types_in_public_api

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/Park/booking.dart';
import 'package:flutter_application_1/Mypages/App%20config/config.dart';
import 'package:flutter_application_1/Mypages/Payment/flouci_payment.dart';
import 'package:flutter_application_1/Mypages/Tickets/ticketdesign.dart';
import 'package:flutter_application_1/components/my_button.dart';
import 'package:http/http.dart' as http;
import 'package:geocoding/geocoding.dart';

class PerDayPage extends StatefulWidget {
  final double latitude;
  final double longitude;
  final String parkingId;
  final String userId;
  List<List<List<bool>>> parkingData;

   PerDayPage(
      {Key? key,
      required this.latitude,
      required this.longitude,
      required this.parkingId,
      required this.userId,
      required this.parkingData})
      : super(key: key);

  @override
  State<PerDayPage> createState() => _PerDayPageState();
}

class _PerDayPageState extends State<PerDayPage> {
  String? _name;
  String? _address;
  String? _imageURL;
  double? _pricePerHour;
  int _selectedIndex = 0;
  DateTime? _arrivalDateTime;
  DateTime? _departureDateTime;
  String? _selectedVehiclePlate;
  double? _totalPayment = 0;
  bool _creditCardSelected = false;
  int? _hours = 0;

  @override
  void initState() {
    super.initState();
    _fetchParkingInfo();
  }

  void _onIndexChanged(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Future<void> _fetchParkingInfo() async {
    try {
      final apiUrl = '${localhost}parking/getparking/${widget.parkingId}';
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final parkingInfo = json.decode(response.body);
        const defaultImageUrl = 'https://via.placeholder.com/200';
        await _fetchAddress(widget.latitude, widget.longitude);

        setState(() {
          _name = parkingInfo['name'];
          _imageURL = parkingInfo['imageUrl'] ?? defaultImageUrl;
          _pricePerHour = parkingInfo['price']?.toDouble();
        });
      } else {
        print(
            'Failed to load parking information. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching parking information: $e');
    }
  }

  Future<void> _fetchAddress(double latitude, double longitude) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(latitude, longitude);

      if (placemarks.isNotEmpty) {
        setState(() {
          _address =
              '${placemarks[0].street ?? ''}, ${placemarks[0].subLocality ?? ''}, ${placemarks[0].locality ?? ''}, ${placemarks[0].postalCode ?? ''}, ${placemarks[0].country ?? ''}';
        });
      } else {
        print(
            'No address information found for the supplied coordinates. Setting default address.');
        setState(() {
          _address = 'Address not available';
        });
      }
    } catch (e) {
      print('Error fetching address: $e');
      setState(() {
        _address = 'Address not available';
      });
    }
  }

  void _calculateTotalPayment() {
    if (_arrivalDateTime != null &&
        _departureDateTime != null &&
        _pricePerHour != null) {
      final duration = _departureDateTime!.difference(_arrivalDateTime!);
      final double hoursWithMinutes = duration.inMinutes / 60;
      final hours = hoursWithMinutes.ceil();
      _hours = hours;
      final totalPayment = hours * _pricePerHour!;
      setState(() {
        _totalPayment = totalPayment;
      });
    }
  }

  Future<void> _selectDateTime(BuildContext context, bool isArrival) async {
    final pickedDateTime = await showDialog<DateTime>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isArrival ? 'Select Arrival' : 'Select Departure'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () async {
                      final pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime(2101),
                      );

                      if (pickedDate != null) {
                        final pickedTime = await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay.now(),
                        );

                        if (pickedTime != null) {
                          DateTime selectedDateTime = DateTime(
                            pickedDate.year,
                            pickedDate.month,
                            pickedDate.day,
                            pickedTime.hour,
                            pickedTime.minute,
                          );

                          if (!isArrival &&
                              selectedDateTime.isBefore(_arrivalDateTime!)) {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text('Invalid Departure Time'),
                                content: const Text(
                                  'Departure time cannot be before arrival time',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text('OK'),
                                  ),
                                ],
                              ),
                            );
                          } else if (!isArrival &&
                              pickedDate.day != _arrivalDateTime!.day) {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text('Invalid Departure Time'),
                                content: const Text(
                                  'In this payment option you are only able to park for a day. If you are going to reserve the parking space for more than a day, please check the other options.',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text('OK'),
                                  ),
                                ],
                              ),
                            );
                          } else if (selectedDateTime.hour >= 0 &&
                              selectedDateTime.hour < 6) {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text('Invalid Time'),
                                content: const Text(
                                  'Time should be between 6:00 AM and 11:59 PM.',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text('OK'),
                                  ),
                                ],
                              ),
                            );
                          } else {
                            Navigator.of(context).pop(selectedDateTime);
                          }
                        }
                      }
                    },
                    child: const Text('Pick Date & Time'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    if (pickedDateTime == null) {
      setState(() {
        if (isArrival) {
          _arrivalDateTime = DateTime.now();
          // Adjust departure time based on the selected arrival time
          _departureDateTime = _arrivalDateTime!.add(const Duration(hours: 1));
        }
      });
    } else if (pickedDateTime != null) {
      setState(() {
        if (isArrival) {
          _arrivalDateTime = pickedDateTime;
          // Adjust departure time based on the selected arrival time
          _departureDateTime = _arrivalDateTime!.add(const Duration(hours: 1));
        } else {
          _departureDateTime = pickedDateTime;
        }
      });
    }

    _calculateTotalPayment();
  }

  String _formatDateTime(DateTime? dateTime) {
    if (dateTime != null) {
      return '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    } else {
      return ''; // or any default value you want
    }
  }

  Future<void> _selectVehiclePlate(BuildContext context) async {
    final response = await http
        .get(Uri.parse('${localhost}get-vehicle?userId=${widget.userId}'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final vehicles = data['vehicles'];

      print('${response.body}');

      if (vehicles.isEmpty) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('No Vehicles'),
            content: const Text('You have no vehicles registered.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      } else {
        final selectedPlate = await showDialog<String>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Select Vehicle Plate'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var vehicle in vehicles)
                  ListTile(
                    title: Text(vehicle['num']),
                    onTap: () => Navigator.of(context).pop(vehicle['num']),
                  ),
              ],
            ),
          ),
        );

        if (selectedPlate != null) {
          setState(() {
            _selectedVehiclePlate = selectedPlate;
          });
        }
      }
    } else {
      print('Failed to load user vehicles: ${response.statusCode}');
    }
  }

  Future<String?> _fetchCreditCardNumber(BuildContext context) async {
    try {
      final response = await http
          .get(Uri.parse('${localhost}getCard?userId=${widget.userId}'));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final card = data['payment'];

        if (card.isEmpty) {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('No Cards Available'),
              content: const Text('You have no Cards registered.'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('OK'),
                ),
              ],
            ),
          );
          return null; // Return null if no card available
        } else {
          final selectedCard = await showDialog<String>(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Select Credit Card'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var cards in card)
                    ListTile(
                      title: Text(cards['cardNumber']),
                      onTap: () =>
                          Navigator.of(context).pop(cards['cardNumber']),
                    ),
                ],
              ),
            ),
          );

          return selectedCard; // Return selected card number
        }
      } else {
        print('Failed to load user cards: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Error fetching user cards: $e');
      return null;
    }
  }

  Future<void> _showPaymentMethodWidget(BuildContext context) async {
    final creditCardNumber =
        await _fetchCreditCardNumber(context); // Fetch credit card number
    return showModalBottomSheet(
      context: context,
      builder: (context) {
        return PaymentMethodWidget(
          onOKPressed: () {
            Navigator.pop(context);
        
          },
          onCreditCardSelected: () {
            setState(() {
              _creditCardSelected = true;
            });
          },
          creditCardNumber: creditCardNumber, // Pass credit card number
        );
      },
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
          'Daily Payment',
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
      body: _name == null
          ? const Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          height: 170,
                          color: Colors.grey[300],
                          child: Image.network(
                            _imageURL!,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 13),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _name!,
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 7),
                              Text(
                                _address!,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.normal,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 8),
                            ],
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          child: const Divider(
                            color: Color.fromRGBO(51, 81, 69, 1),
                            thickness: 3.5,
                            height: 10,
                          ),
                        ),
                        const SizedBox(height: 7),
                        const Text(
                          'Parking options explained',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Color.fromRGBO(255, 205, 41, 1.0),
                          ),
                        ),
                        const SizedBox(height: 7),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Container(
                                width: double.infinity,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: const Color.fromRGBO(51, 81, 69, 1),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  GestureDetector(
                                    onTap: () => _onIndexChanged(0),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        color: _selectedIndex == 0
                                            ? const Color.fromRGBO(
                                                255, 205, 41, 1.0)
                                            : Colors.transparent,
                                      ),
                                      child: Text(
                                        'Online',
                                        style: TextStyle(
                                          color: _selectedIndex == 0
                                              ? Colors.black
                                              : Colors.white,
                                          fontWeight: _selectedIndex == 0
                                              ? FontWeight.bold
                                              : FontWeight.normal,
                                        ),
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () => _onIndexChanged(1),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        color: _selectedIndex == 1
                                            ? const Color.fromRGBO(
                                                255, 205, 41, 1.0)
                                            : Colors.transparent,
                                      ),
                                      child: Text(
                                        'On-exit',
                                        style: TextStyle(
                                          color: _selectedIndex == 1
                                              ? Colors.black
                                              : Colors.white,
                                          fontWeight: _selectedIndex == 1
                                              ? FontWeight.bold
                                              : FontWeight.normal,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Arriving',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            Text(
                              'Departing',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () => _selectDateTime(context, true),
                              child: Container(
                                width: 180,
                                height: 70,
                                decoration: BoxDecoration(
                                  color: const Color.fromRGBO(51, 81, 69, 1),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                  child: Text(
                                    _formatDateTime(_arrivalDateTime),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () => _selectDateTime(context, false),
                              child: Container(
                                width: 180,
                                height: 70,
                                decoration: BoxDecoration(
                                  color: const Color.fromRGBO(51, 81, 69, 1),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                  child: Text(
                                    _formatDateTime(_departureDateTime),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color.fromRGBO(51, 81, 69, 1),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () => _selectVehiclePlate(
                              context), // Call _selectVehiclePlate function
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                'Select Vehicle',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: 10),
                              Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: Colors.white,
                                size: 30,
                              ),
                            ],
                          ),
                        ),
                        if (_selectedVehiclePlate != null) ...[
                          const SizedBox(height: 20),
                          Text(
                            'Selected Vehicle Plate: $_selectedVehiclePlate',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                        const SizedBox(
                          height: 4,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Container(
                            height: 220,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: const Color.fromRGBO(51, 81, 69, 1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                if (_totalPayment != null) ...[
                                  const SizedBox(height: 20),
                                  const Padding(
                                    padding: EdgeInsets.only(left: 8.0),
                                    child: Text(
                                      'Price breakdown:', // Display total payment amount
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                      textAlign: TextAlign.start,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Padding(
                                        padding: EdgeInsets.all(8.0),
                                        child: Text(
                                          'Price per hour:',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.normal,
                                            fontSize: 16,
                                          ),
                                          textAlign: TextAlign.start,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text(
                                          '$_pricePerHour',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.normal,
                                            fontSize: 16,
                                          ),
                                          textAlign: TextAlign.end,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Padding(
                                        padding: EdgeInsets.all(8.0),
                                        child: Text(
                                          'Period of reservation:',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.normal,
                                            fontSize: 16,
                                          ),
                                          textAlign: TextAlign.start,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text(
                                          '$_hours',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.normal,
                                            fontSize: 16,
                                          ),
                                          textAlign: TextAlign.end,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.all(8.0),
                                    child: Divider(
                                      color: Color.fromRGBO(30, 53, 47, 1),
                                      thickness: 2,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      '$_totalPayment',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.normal,
                                        fontSize: 16,
                                      ),
                                      textAlign: TextAlign.end,
                                    ),
                                  ),
                                ]
                              ],
                            ),
                          ),
                        ),
                        if (_selectedIndex == 0) ...[
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color.fromRGBO(51, 81, 69, 1),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () => _showPaymentMethodWidget(
                                context), // Call _showPaymentMethodWidget function
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  'Select Payment Method',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  color: Colors.white,
                                  size: 30,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 30),
                        ],
                        if (_selectedIndex == 1) ...[
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 80,
                              color: const Color.fromRGBO(30, 53, 47, 1),
                              child: MyButton(
                                text: 'Book Now',
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => BookingPage(parkingData: widget.parkingData, longitude: widget.longitude, latitude: widget.latitude, userId: widget.userId, parkingId: widget.parkingId,),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                MyButton(
                  text: 'Confirm & Pay',
                  onPressed: () async {
                    final Map<String, dynamic> amount = {
                      "amount": _totalPayment.toString(),
                    };

                    final response = await http.post(
                      Uri.parse('${localhost}api/payment'),
                      headers: {"Content-Type": "application/json"},
                      body: jsonEncode(amount),
                    );

                    print('${response.body}');

                    if (response.statusCode == 200) {
                      final Map<String, dynamic> responseBody =
                          jsonDecode(response.body);
                      final paymentUrl = responseBody['paymentUrl'];
                      final paymentStatus = responseBody['paymentStatus'];

                      print('paymentUrl: $paymentUrl');

                      if (paymentUrl != null && paymentUrl.isNotEmpty) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FlouciPage(
                                paymentUrl: paymentUrl,
                                paymentStatus: paymentStatus),
                          ),
                        );
                      }
                    }
                  },
                ),
              ],
            ),
    );
  }
}

class PaymentMethodWidget extends StatefulWidget {
  final VoidCallback onOKPressed;
  final VoidCallback onCreditCardSelected;
  final String? creditCardNumber;

  const PaymentMethodWidget({
    Key? key,
    required this.onOKPressed,
    required this.onCreditCardSelected,
    this.creditCardNumber,
  }) : super(key: key);

  @override
  _PaymentMethodWidgetState createState() => _PaymentMethodWidgetState();
}

class _PaymentMethodWidgetState extends State<PaymentMethodWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Payment Method',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: widget.onCreditCardSelected,
            child: const Row(
              children: [
                Icon(Icons.credit_card),
                SizedBox(width: 10),
                Text('Credit Card'),
              ],
            ),
          ),
          const SizedBox(height: 10),
          if (widget.creditCardNumber != null)
            Text('Credit Card Number: ${widget.creditCardNumber}'),
          ElevatedButton(
            onPressed: widget.onOKPressed,
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
