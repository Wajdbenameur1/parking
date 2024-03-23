import 'package:flutter/material.dart';
import 'package:flutter_application_1/Mypages/description.dart';
import 'package:flutter_application_1/Mypages/search_page.dart';
import 'package:flutter_osm_plugin/flutter_osm_plugin.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class DestinationPage extends StatefulWidget {
  final dynamic token;

  const DestinationPage({Key? key, required this.token}) : super(key: key);

  @override
  State<DestinationPage> createState() => _DestinationPageState();
}

class _DestinationPageState extends State<DestinationPage> with OSMMixinObserver {
  late String email;
  late MapController controller;

  @override
  void initState() {
    super.initState();
    controller = MapController(
      initPosition: GeoPoint(latitude: 23.02750618230479, longitude: 72.58131973941731), // Tunisia coordinates
    );
    controller.addObserver(this);
    Map<String, dynamic> jwtDecodedToken = JwtDecoder.decode(widget.token);
    email = jwtDecodedToken['email'] ?? 'default@email.com';

     
  }

  void _navigateToSearchPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SearchPage()),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                OSMFlutter(
                  controller: controller,
                  osmOption: OSMOption(
                    userTrackingOption: const UserTrackingOption(
                      enableTracking: true,
                      unFollowUser: false,
                    ),
                    zoomOption: const ZoomOption(
                      initZoom: 8,
                      minZoomLevel: 3,
                      maxZoomLevel: 19,
                      stepZoom: 1.0,
                    ),
                    userLocationMarker: UserLocationMaker(
                      personMarker: const MarkerIcon(
                        icon: Icon(
                          Icons.location_history_rounded,
                          color: Colors.red,
                          size: 48,
                        ),
                      ),
                      directionArrowMarker: const MarkerIcon(
                        icon: Icon(
                          Icons.double_arrow,
                          size: 48,
                        ),
                      ),
                    ),
                    roadConfiguration: const RoadOption(
                      roadColor: Colors.yellowAccent,
                    ),
                    markerOption: MarkerOption(
                      defaultMarker: const MarkerIcon(
                        icon: Icon(
                          Icons.person_pin_circle,
                          color: Colors.blue,
                          size: 56,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 40,
                  left: 20,
                  child: Container(
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color.fromRGBO(51, 81, 69, 1),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new_rounded),
                      color: Colors.white,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ),
                Positioned(
                  top: 110,
                  left: 20,
                  right: 20,
                  child: GestureDetector(
                    onTap: () {
                      _navigateToSearchPage(context);
                    },
                    child: Container(
                      height: 45,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Search',
                              style: TextStyle(
                                color: Colors.grey[600],
                              ),
                            ),
                          ),
                          Icon(
                            Icons.search,
                            color: Colors.grey[600],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  left: 10,
                  right: 10,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DescriptionPage(),
                        ),
                      );
                    },
                    child: Container(
                      height: 150,
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(30, 53, 47, 1),
                        shape: BoxShape.rectangle,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  void addMarker() async {
    // ignore: avoid_print
    print("Adding marker...");
    await controller.setMarkerOfStaticPoint(
      id: "park",
      markerIcon: MarkerIcon(
        iconWidget: Image.asset(
          "lib/images/parkinglocation.png",
          width: 80,
          height: 80,
        ),
      ),
    );
    await controller.setMarkerOfStaticPoint(
      id: "user",
      markerIcon: MarkerIcon(
        iconWidget: Image.asset(
          "lib/images/userlocation.png",
          width: 80,
          height: 80,
        ),
      ),
    );
    await controller.setStaticPosition(
      [GeoPoint(latitude: 23.02750618230479, longitude: 72.58131973941731)], // Tunisia coordinates
      "park",
    );
      await controller.setStaticPosition(
      [GeoPoint(latitude: 23.02726396414328, longitude: 72.5851928489523)], // Tunisia coordinates
      "user",
    );
    // ignore: avoid_print
    print("Marker added.");
    
  }

@override
Future<void> mapIsReady(bool isReady) async{
   print("Map is ready: $isReady");
  if (isReady) {
    addMarker();
  }
  
}

}
