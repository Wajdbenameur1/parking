// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/App%20config/config.dart';
import 'package:flutter_application_1/Mypages/Payment/package.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class BookingPage extends StatefulWidget {
  final double latitude;
  final double longitude;
  final String parkingId;
  final String? parkingName;
  final String userId;
  final dynamic token;
  final double userlatitude;
  final double userlongitude;
  final List<List<List<bool>>> parkingData;

  BookingPage({
    Key? key,
    required this.longitude,
    required this.latitude,
    required this.userId,
    required this.parkingId,
    required this.token,
    required this.parkingName,
    required this.userlatitude,
    required this.userlongitude,
    required this.parkingData,
  }) : super(key: key);

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  late PageController _pageController;
  int _currentPage = 1; // Start from the second floor
  List<Floor> _floors = []; // Initialize _floors with an empty list
  ParkingPlace? _selectedPlace;

  @override
  void initState() {
    super.initState();
    print('this is the parking name in the booking page : ${widget.parkingName}');
    _pageController = PageController(
        initialPage: _currentPage -
            1); // Initialize the PageController with _currentPage - 1
    _fetchFloors();
  }

  Future<void> _fetchFloors() async {
    final response = await http
        .get(Uri.parse('${localhost}parking/floors/${widget.parkingId}'));
    if (response.statusCode == 200) {
      setState(() {
        final data = json.decode(response.body);
        _floors = List<Floor>.from(
            data['floors'].map((floor) => Floor.fromJson(floor)));
      });
    } else {
      throw Exception('Failed to load floors');
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _selectPlace(ParkingPlace place) {
    setState(() {
      _selectedPlace = place;
    });
    print(place);
  }

  void _doneButtonPressed() {
    // Implement the action to be performed when the "Done" button is pressed
    if (_selectedPlace != null) {
      print("Selected Place Information:");
      print("Floor Index: ${_selectedPlace!.floorIndex}");
      print("Row: ${_selectedPlace!.row}");
      print("Column: ${_selectedPlace!.column}");
      print("Name: ${_selectedPlace!.name}");
      print("Status: ${_selectedPlace!.status}");
      print("Code: ${_selectedPlace!.code}");
      print("Battery: ${_selectedPlace!.battery}");
      // Place is selected, proceed with booking
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PackagePage(
            latitude: widget.latitude,
            longitude: widget.longitude,
            parkingId: widget.parkingId,
            userId: widget.userId,
            userlatitude: widget.userlatitude,
            parkingName : widget.parkingName,
            userlongitude: widget.userlongitude,
            parkingData: widget.parkingData,
            token: widget.token,
            selectedPlace: _selectedPlace,
          ),
        ),
      );
    } else {
      // No place is selected, show an alert or a message to select a place
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Please select a parking place'),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('OK'),
              ),
            ],
          );
        },
      );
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
      body: _floors.isNotEmpty
          ? SafeArea(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _floors.length,
                itemBuilder: (context, index) {
                  final floor = _floors[index];
                  return FloorPage(
                    floor: floor,
                    onSelectPlace: _selectPlace,
                    selectedPlace: _selectedPlace,
                  );
                },
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index + 1;
                    _selectedPlace =
                        null; // Reset selected place on page change
                  });
                },
              ),
            )
          : const Center(child: CircularProgressIndicator()),
      bottomNavigationBar: _floors.isNotEmpty
          ? Container(
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 67, 106, 90),
                borderRadius: BorderRadius.vertical(top: Radius.circular(10.0)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  BottomNavigationBar(
                    backgroundColor: Colors.transparent,
                    selectedItemColor: Colors.white,
                    unselectedItemColor: Colors.white.withOpacity(0.5),
                    currentIndex: _currentPage - 1,
                    onTap: (index) {
                      _pageController.animateToPage(
                        index,
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                    },
                    items: List.generate(
                      _floors.length,
                      (index) => BottomNavigationBarItem(
                        icon: Text(
                          'Floor ${index + 1}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        label: '',
                      ),
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _doneButtonPressed,
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all<Color>(
                          const Color.fromRGBO(255, 205, 41, 1),
                        ),
                        shape: MaterialStateProperty.all<OutlinedBorder>(
                          const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                        ),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16.0),
                        child: Text(
                          'Done',
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          : null,
    );
  }
}

class FloorPage extends StatelessWidget {
  final Floor floor;
  final Function(ParkingPlace) onSelectPlace;
  final ParkingPlace? selectedPlace;

  const FloorPage({
    Key? key,
    required this.floor,
    required this.onSelectPlace,
    required this.selectedPlace,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: floor.columns,
              mainAxisSpacing: 0,
              crossAxisSpacing: 0,
              childAspectRatio: 1.1, // Adjust this value to change aspect ratio
            ),
            itemCount: floor.rows * floor.columns,
            itemBuilder: (context, index) {
              int rowIndex = index ~/ floor.columns;
              int colIndex = index % floor.columns;
              final place = floor.places.firstWhere(
                (place) => place.row == rowIndex && place.column == colIndex,
                orElse: () => ParkingPlace(
                  floorIndex: floor.floorIndex,
                  row: rowIndex,
                  column: colIndex,
                  name: '',
                  status: false,
                  code: '',
                  battery: 0,
                ),
              );
              return PlaceWidget(
                place: place,
                onTap: () {
                  if (!place.status) {
                    onSelectPlace(place);
                  }
                },
                isSelected: selectedPlace == place,
              );
            },
          ),
        ),
      ],
    );
  }
}

class PlaceWidget extends StatelessWidget {
  final ParkingPlace place;
  final VoidCallback onTap;
  final bool isSelected;

  const PlaceWidget({
    Key? key,
    required this.place,
    required this.onTap,
    required this.isSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(8.0),
        width: 200, // Adjust width as needed
        height: 150, // Adjust height as needed
        decoration: BoxDecoration(
          color: isSelected
              ? const Color.fromRGBO(255, 205, 41, 1)
              : place.name.isNotEmpty
                  ? Colors.white
                  : Colors.transparent,
          borderRadius: BorderRadius.circular(10), // Add BorderRadius here
        ),
        child: place.status
            ? Center(
                child: Image.asset(
                  'lib/images/park.png',
                  width: 70, // Adjust width as needed
                  height: 70, // Adjust height as needed
                ),
              )
            : Center(
                child: Text(
                  place.name,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                  ),
                ),
              ),
      ),
    );
  }
}

class Floor {
  final String floorIndex;
  final int rows;
  final int columns;
  final List<List<bool>> parkingData;
  final List<ParkingPlace> places;

  Floor({
    required this.floorIndex,
    required this.rows,
    required this.columns,
    required this.parkingData,
    required this.places,
  });

  factory Floor.fromJson(Map<String, dynamic> json) {
    return Floor(
      floorIndex: json['floorIndex'],
      rows: json['rows'],
      columns: json['columns'],
      parkingData: List<List<bool>>.from(
          json['parkingData'].map((data) => List<bool>.from(data))),
      places: List<ParkingPlace>.from(
          json['places'].map((place) => ParkingPlace.fromJson(place))),
    );
  }
}

class ParkingPlace {
  final String floorIndex;
  final int row;
  final int column;
  final String name;
  final bool status;
  final String code;
  final int battery;

  ParkingPlace({
    required this.floorIndex,
    required this.row,
    required this.column,
    required this.name,
    required this.status,
    required this.code,
    required this.battery,
  });

  factory ParkingPlace.fromJson(Map<String, dynamic> json) {
    return ParkingPlace(
      floorIndex: json['floorIndex'],
      row: json['row'],
      column: json['column'],
      name: json['name'],
      status: json['status'],
      code: json['code'],
      battery: json['battery'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'floorIndex': floorIndex,
      'row': row,
      'column': column,
      'name': name,
      'status': status,
      'code': code,
      'battery': battery,
    };
  }
}
