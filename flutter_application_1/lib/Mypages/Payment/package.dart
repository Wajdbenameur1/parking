import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/Payment/full_payment.dart';
import 'package:flutter_application_1/Mypages/Payment/per_day_page.dart';
import 'package:flutter_application_1/Mypages/Payment/per_month_page.dart';
import 'package:flutter_application_1/Mypages/Payment/per_sixmonth.dart';

class PackagePage extends StatefulWidget {
  final double latitude;
  final double longitude;
  final String parkingId;
  final String userId;
  final List<List<List<bool>>> parkingData;
  const PackagePage({
    Key? key,
    required this.latitude,
    required this.longitude,
    required this.parkingId,
    required this.userId, required this.parkingData ,
  }) : super(key: key);

  @override
  State<PackagePage> createState() => _PackagePageState();
}

class _PackagePageState extends State<PackagePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        centerTitle: true,
        title: const Text(
          'Payment Packages',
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
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                PackageOption(
                  title: 'Per Day',
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => PerDayPage(latitude: widget.latitude, longitude: widget.longitude, parkingId: widget.parkingId, userId: widget.userId, parkingData: widget.parkingData,)));
                  },
                ),
                const SizedBox(width: 30),
                PackageOption(
                  title: 'Per Month',
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => PerMonthPage(latitude: widget.latitude, longitude: widget.longitude, parkingId: widget.parkingId, userId: widget.userId,)));
                  },
                ),
              ],
            ),
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                PackageOption(
                  title: 'Per 6 Months',
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => PerSixMonthPage(latitude: widget.latitude, longitude: widget.longitude, parkingId: widget.parkingId, userId: widget.userId,)));
                  },
                ),
                const SizedBox(width: 30),
                PackageOption(
                  title: 'Full Payment',
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => FullPayPage(latitude: widget.latitude, longitude: widget.longitude, parkingId: widget.parkingId, userId: widget.userId,)));
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class PackageOption extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const PackageOption({Key? key, 
    required this.title,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 180,
        height: 280,
        decoration: BoxDecoration(
          color: const Color.fromRGBO(255, 205, 41, 1.0),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
