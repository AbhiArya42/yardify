import 'package:flutter_riverpod/flutter_riverpod.dart';

final selectedLocationProvider = StateProvider<String>((ref) {
  return 'Mumbai, India'; // default
});
