import 'dart:convert';
import 'package:admiin/addparking.dart';
import 'package:admiin/config.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

class ParkingFloor {
  final int rows;
  final int columns;
  final List<List<bool>> parkingData;

  ParkingFloor({
    required this.rows,
    required this.columns,
    required this.parkingData,
  });
}

class ParkingDesign extends StatefulWidget {
  final int floors;
  final int columns;
  final int rows;
  final dynamic parkingId;
  final String token;
  const ParkingDesign({
    Key? key,
    required this.floors,
    required this.columns,
    required this.rows,
    required this.parkingId,
    required this.token,
  }) : super(key: key);

  @override
  State<ParkingDesign> createState() => _ParkingDesignState();
}

class _ParkingDesignState extends State<ParkingDesign> {
  late List<ParkingFloor> floors;
  late PageController _pageController;
  int _currentPage = 0;
  int _selectedPlacesCount = 0;
  late List<List<String?>> sensorCodes; // Codes des capteurs pour chaque place
  late List<List<int?>> batteryLevels; // Niveaux de batterie pour chaque place
  bool _isParkingValid = false;

  @override
  void initState() {
    super.initState();
    _createFloors();
    _pageController = PageController(initialPage: 0);
    _initializeSensorCodes();
  }

  void _initializeSensorCodes() {
    // Initialiser les codes de capteurs pour chaque place
    sensorCodes = List.generate(
      widget.floors,
      (floorIndex) => List.generate(
        widget.rows * widget.columns,
        (index) => null,
      ),
    );

    // Initialiser les niveaux de batterie pour chaque place
    batteryLevels = List.generate(
      widget.floors,
      (floorIndex) => List.generate(
        widget.rows * widget.columns,
        (index) => null,
      ),
    );
  }

  void _createFloors() {
    floors = List.generate(
      widget.floors,
      (floorIndex) => ParkingFloor(
        rows: widget.rows,
        columns: widget.columns,
        parkingData: List.generate(
          widget.rows,
          (rowIndex) => List.generate(
            widget.columns,
            (colIndex) => false,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 53, 47, 1),
      appBar: AppBar(
        automaticallyImplyLeading: false, // This line removes the back icon
        backgroundColor: const Color.fromRGBO(51, 81, 69, 1),
        centerTitle: true,
        leading: IconButton(
    icon: Icon(Icons.arrow_back),
    onPressed: () {
      Navigator.pop(context);
    },
  ),
        title: const Text(
          'Parking Design',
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
              itemCount: floors.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                  _updateParkingValidity();
                });
              },
              itemBuilder: (context, index) {
                return buildParkingTable(index);
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_currentPage > 0)
                ElevatedButton(
                  onPressed: () {
                    _pageController.previousPage(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.ease,
                    );
                  },
                  child: const Text('Previous'),
                ),
              const SizedBox(width: 20),
              if (_currentPage < floors.length - 1)
                ElevatedButton(
                  onPressed: _isParkingValid
                      ? () {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.ease,
                          );
                        }
                      : null,
                  child: const Text('Next'),
                ),
              if (_currentPage == floors.length - 1)
                ElevatedButton(
                  onPressed: _isParkingValid ? _validateParking : null,
                  child: const Text('Valider'),
                ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Nombre de places sélectionnées: $_selectedPlacesCount',
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  void _updateParkingValidity() {
    bool isValid = false;
    for (int i = 0; i < floors[_currentPage].rows; i++) {
      for (int j = 0; j < floors[_currentPage].columns; j++) {
        if (floors[_currentPage].parkingData[i][j]) {
          isValid = true;
          break;
        }
      }
      if (isValid) break;
    }
    setState(() {
      _isParkingValid = isValid;
    });
  }

  void _validateParking() {
    _addParkingData();
  }

  void _addParkingData() async {
    try {
      // Construire les données à envoyer au serveur
      List<Map<String, dynamic>> floorsData = [];
      for (int i = 0; i < floors.length; i++) {
        List<Map<String, dynamic>> placesData = [];
        for (int j = 0; j < floors[i].rows; j++) {
          for (int k = 0; k < floors[i].columns; k++) {
            if (floors[i].parkingData[j][k]) {
              final data = await _showSensorCodeDialog(i, j, k);
              String? sensorCode = data[0] as String?;
              int? battery = data[1] as int?;
              if (sensorCode != null && battery != null) {
                placesData.add({
                  'row': j,
                  'column': k,
                  'name': 'Place ${j + 1}${String.fromCharCode(k + 65)}',
                  'status': false, // Vous pouvez définir le statut en fonction de votre logique
                  'code': sensorCode,
                  'battery': battery
                });
              }
            }
          }
        }
        floorsData.add({
          'floorIndex': i.toString(),
          'rows':widget.rows,
          'columns':widget.columns,
          'parkingData': floors[i].parkingData,
          'places': placesData,
        });
      }

      // Envoyer les données au serveur
      final response = await http.post(
        Uri.parse('${localhost}parking/addParkingData'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(<String, dynamic>{
          'parkingId': widget.parkingId,
          'floors': floorsData,
          'selectedPlacesCount': _selectedPlacesCount,
        }),
      );
      print(widget.parkingId);
      print('Response status code: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 201) {
        // Si les données ont été enregistrées avec succès
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Parking data added successfully'),
          ),
        );
         Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => AddParking(token: widget.token)),
      );
      } else {
        // Si une erreur s'est produite lors de l'enregistrement des données
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to add parking data'),
          ),
        );
      }
    } catch (error) {
      print('Error adding parking data: $error');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Error adding parking data'),
        ),
      );
    }
  }

  Future<List<dynamic>> _showSensorCodeDialog(int floorIndex, int rowIndex, int colIndex) async {
    String? sensorCode;
    int? battery;
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Enter Sensor Code and Battery for Place ${rowIndex + 1}${String.fromCharCode(colIndex + 65)}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                onChanged: (value) {
                  sensorCode = value;
                },
                decoration: const InputDecoration(
                  hintText: 'Sensor Code',
                ),
              ),
              TextField(
                onChanged: (value) {
                  battery = int.tryParse(value);
                },
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  hintText: 'Battery',
                ),
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop([sensorCode, battery]);
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
    return [sensorCode, battery];
  }

  Widget buildParkingTable(int floorIndex) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SingleChildScrollView(
        child: DataTable(
          dataRowHeight: 70, // Control the height of the rows
          dividerThickness: 0, // Control the thickness of the divider
          decoration: BoxDecoration(
            border: Border.all(color: const Color.fromRGBO(30, 53, 47, 1)),
          ),
          columnSpacing: 0.0,
          columns: List.generate(
            floors[floorIndex].columns,
            (index) => DataColumn(
              label: Container(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: const Text(''),
              ),
            ),
          ),
          rows: List.generate(
            floors[floorIndex].rows,
            (rowIndex) => DataRow(
              color: MaterialStateColor.resolveWith((states) {
                return Colors.black; // Change the row color here
              }),
              cells: List.generate(
                floors[floorIndex].columns,
                (colIndex) => DataCell(
                  Padding(
                    padding: EdgeInsets.zero,
                    child: ParkingCell(
                      isSelected: floors[floorIndex].parkingData[rowIndex][colIndex],
                      name: 'Place ${rowIndex + 1}${String.fromCharCode(colIndex + 65)}',
                      status: 'Free', // Vous pouvez changer le statut en fonction de votre logique
                      onTap: () {
                        setState(() {
                          if (!floors[floorIndex].parkingData[rowIndex][colIndex]) {
                            _selectedPlacesCount++;
                          } else {
                            _selectedPlacesCount--;
                          }
                          floors[floorIndex].parkingData[rowIndex][colIndex] =
                              !floors[floorIndex].parkingData[rowIndex][colIndex];
                          _updateParkingValidity();
                        });
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ParkingCell extends StatefulWidget {
  final bool isSelected;
  final String name;
  final String status;
  final VoidCallback onTap;

  const ParkingCell({
    Key? key,
    required this.isSelected,
    required this.name,
    required this.status,
    required this.onTap,
  }) : super(key: key);

  @override
  State<ParkingCell> createState() => _ParkingCellState();
}

class _ParkingCellState extends State<ParkingCell> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        width: 80,
        height: 40,
        decoration: BoxDecoration(
          //border: Border.all(color: Colors.white),
          color: widget.isSelected ? Colors.white : Colors.transparent,
        ),
        child: Center(
          child: Text(
            widget.isSelected ? widget.name : widget.status,
            style: TextStyle(
                color: widget.isSelected ? Colors.black : Colors.white),
          ),
        ),
      ),
    );
  }
}




