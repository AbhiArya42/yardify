import 'package:flutter_riverpod/flutter_riverpod.dart';

/// When true → Explore search box should auto-focus
final exploreSearchFocusProvider = StateProvider<bool>((ref) => false);
