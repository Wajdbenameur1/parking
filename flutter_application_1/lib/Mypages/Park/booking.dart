import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/Payment/package.dart';

class BookingPage extends StatefulWidget {
  final List<List<List<bool>>> parkingData;
final double latitude;
  final double longitude;
  final String parkingId;
  final String userId;

  BookingPage({Key? key, required this.parkingData, required this.longitude,required this.latitude,required this.userId,required this.parkingId}) : super(key: key);

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  late PageController _pageController;
  int _currentPage = 1; // Commence par la deuxième floor

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentPage - 1); // Initialiser le PageController avec _currentPage - 1
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        centerTitle: true,
        title: const Text(
          'Booking Parking',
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
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (int page) {
                setState(() {
                  _currentPage = page + 1; // Ajouter 1 pour correspondre à l'index de floor
                  print('Page changed: $_currentPage');
                });
              },
              itemCount: widget.parkingData.length,
              itemBuilder: (context, i) {
                return FloorPage(
                  floorData: widget.parkingData[i],
                );
              },
            ),
          ),
          BottomAppBar(
            color: const Color.fromRGBO(51, 81, 69, 1),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                widget.parkingData.length,
                (index) => GestureDetector(
                  onTap: () {
                    _pageController.animateToPage(
                      index,
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      'Floor ${index + 1}',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 50,
            child: ElevatedButton(
              onPressed: () {
               Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PackagePage(latitude: widget.latitude , longitude: widget.longitude, parkingId: widget.parkingId, userId: widget.userId, parkingData: [],)),
    );
  
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.yellow, // Couleur jaune
                textStyle: TextStyle(fontSize: 20), // Taille du texte
              ),
              child: Text('Done'),
            ),
          ),
        ],
      ),
    );
  }
}

class FloorPage extends StatelessWidget {
  final List<List<bool>> floorData;

  FloorPage({Key? key, required this.floorData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 50),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: floorData[0].length,
              childAspectRatio: 3 / 2,
              crossAxisSpacing: 10.0,
              mainAxisSpacing: 10.0,
            ),
            itemCount: floorData.length * floorData[0].length,
            itemBuilder: (context, index) {
              final rowIndex = index ~/ floorData[0].length;
              final columnIndex = index % floorData[0].length;
              return Container(
                height: MediaQuery.of(context).size.width / 3 / 2,
                decoration: BoxDecoration(
                  color: floorData[rowIndex][columnIndex] ? Colors.white : const Color.fromRGBO(30, 53, 47, 1),
                  borderRadius: BorderRadius.circular(10),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
