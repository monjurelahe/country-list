import 'dart:convert';

import 'package:country_list/models/country.dart';
import 'package:http/http.dart' as http;

class CountryRepository {
  // Repository methods would go here
  static const String _baseUrl = 'https://countrylist.teamrabbil.com/api';
  static const String _endpoint = '/country-list';

  Future<List<Country>> getCountries() async {
    try {
      print('🌍 Fetching countries from: $_baseUrl$_endpoint');
      final response = await http.get(
        Uri.parse('$_baseUrl$_endpoint'),
        headers: {'Content-Type': 'application/json'},
      );

      print('🌍 Response status: ${response.statusCode}');
      print('🌍 Response body: ${response.body}');

      if (response.statusCode == 200) {
        final List<dynamic> countryJson = json.decode(response.body);
        print('🌍 Parsed ${countryJson.length} countries');
        return countryJson.map((json) => Country.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load countries: ${response.statusCode}');
      }
    } catch (e) {
      print('🌍 Error fetching countries: $e');
      throw Exception('Failed to load countries $e');
    }
  }
}
