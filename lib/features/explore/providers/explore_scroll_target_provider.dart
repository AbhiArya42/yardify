import 'package:flutter_riverpod/flutter_riverpod.dart';

enum ExploreScrollTarget {
  none,
  trending,
  trendingOnly,
}

final exploreScrollTargetProvider =
StateProvider<ExploreScrollTarget>(
      (ref) => ExploreScrollTarget.none,
);
