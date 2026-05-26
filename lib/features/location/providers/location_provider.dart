import 'package:flutter_riverpod/flutter_riverpod.dart';

final selectedLocationProvider = StateProvider<String>((ref) {
  return 'Dadri'; // default
});

final popularCitiesProvider = Provider<List<Map<String, String>>>((ref) {
  return [
    {'city': 'Mumbai', 'state': 'Maharashtra'},
    {'city': 'Delhi', 'state': 'NCR'},
    {'city': 'Bangalore', 'state': 'Karnataka'},
    {'city': 'Chennai', 'state': 'Tamil Nadu'},
    {'city': 'Kolkata', 'state': 'West Bengal'},
    {'city': 'Hyderabad', 'state': 'Telangana'},
    {'city': 'Pune', 'state': 'Maharashtra'},
    {'city': 'Ahmedabad', 'state': 'Gujarat'},
    {'city': 'Jaipur', 'state': 'Rajasthan'},
    {'city': 'Lucknow', 'state': 'uttar Pradesh'},
    {'city': 'Kanpur', 'state': 'Uttar Pradesh'},
    {'city': 'Nagpur', 'state': 'Maharashtra'},
    {'city': 'Patna', 'state': 'Bihar'},
    {'city': 'Indore', 'state': 'Madhya Pradesh'},
  ];
});
