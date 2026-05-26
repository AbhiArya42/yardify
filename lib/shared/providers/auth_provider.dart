import 'package:flutter_riverpod/flutter_riverpod.dart';

/// TEMP: false = logged out, true = logged in
final isLoggedInProvider = StateProvider<bool>((ref) => false);
