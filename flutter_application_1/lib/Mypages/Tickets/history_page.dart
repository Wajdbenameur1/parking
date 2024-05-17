import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/Tickets/ticket_page.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class MyHistoryPage extends StatefulWidget {
  final dynamic token;
  final double userlongitude;
  final double userlatitude;
  const MyHistoryPage({Key? key, required this.token,required this.userlatitude,required this.userlongitude}) : super(key: key);
  @override
  State<MyHistoryPage> createState() => _MyHistoryPageState();
}

class _MyHistoryPageState extends State<MyHistoryPage> {
  late String email;

  @override
  void initState() {
    super.initState();
    Map<String, dynamic> jwtDecodedToken = JwtDecoder.decode(widget.token);

    email = jwtDecodedToken['email'] ?? 'default@email.com';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        title: const Text(
          'My Tickets',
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
      body: Column(
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Container(
              margin: EdgeInsets.only(
                top: MediaQuery.of(context).size.height * 0.025,
                right: MediaQuery.of(context).size.width * 0.05,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GestureDetector(
                    onTap: () {
                      // Navigation logic for "In Progress" page
                      // You can replace MyInProgressPage with the actual page you want to navigate to
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MyTicketPage(
                            token: widget.token, userlatitude: widget.userlatitude, userlongitude: widget.userlongitude,
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      'In Progress',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  GestureDetector(
                    onTap: () {
                      // Navigation logic for "History" page
                      // You can replace MyHistoryPage with the actual page you want to navigate to
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MyHistoryPage(
                            token: widget.token, userlatitude: widget.userlatitude,userlongitude: widget.userlongitude,
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      'History',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.025),
          Container(
            height: 5,
            width: MediaQuery.of(context).size.width * 0.95,
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(10),
              color: const Color.fromRGBO(51, 81, 69, 1),
            ),
          ),
        ],
      ),
    );
  }
}
