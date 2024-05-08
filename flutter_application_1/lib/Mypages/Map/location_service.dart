// ignore_for_file: avoid_print

import 'package:flutter_application_1/Mypages/App%20config/consts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;

class LocationService {
  final String key = GOOGLE_MAPS_API_KEY;
  
Future<String> getPlaceId(String input) async {
 final String url =
      'https://maps.googleapis.com/maps/api/place/findplacefromtext/json?input=$input&inputtype=textquery&key=$key';
 var response = await http.get(Uri.parse(url));
 var json = convert.jsonDecode(response.body);
 var candidates = json['candidates'] as List;
 if (candidates.isEmpty) {
    throw Exception('No place found for the given input');
 }
 var placeId = candidates[0]['place_id'] as String;
 print(placeId);
 return placeId;
}


  Future<Map<String, dynamic>> getPlace(String input) async {
    final placeId = await getPlaceId(input);
    final String url =
        'https://maps.googleapis.com/maps/api/place/details/json?place_id=$placeId&key=$key';

    var response = await http.get(Uri.parse(url));
    var json = convert.jsonDecode(response.body);
    var results = json['result'] as Map<String, dynamic>;
    print(results);
    return results;
  }
}
