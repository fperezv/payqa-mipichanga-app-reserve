import 'dart:convert';
import 'package:mi_pichanga/data/rr/response/location.response.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalData {
  LocalData._privateConstructor();

  static final LocalData _instance = LocalData._privateConstructor();

  static LocalData get instance => _instance;

  static Future<List<LocationResponse>> getLocations() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final locations = prefs.getString(ConstantsSharedPreferences.locationsSharedPreferences);

    if (locations != null) {
      final items = LocationResponse.decode(locations);
      return items;
    } else {
      return [];
    }
  }

  static setLocations(List<LocationResponse> items) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString(ConstantsSharedPreferences.locationsSharedPreferences, LocationResponse.encode(items));
  }
}

class ConstantsSharedPreferences {
  static String locationsSharedPreferences = "locationsSharedPreferences";
}
