import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bookingyard/features/home/data/models/trending_service_model.dart';
import 'package:bookingyard/features/home/data/repositories/trending_repository.dart';

final trendingRepositoryProvider =
Provider<TrendingRepository>((ref) {
  return TrendingRepository();
});

final trendingServicesProvider =
FutureProvider.autoDispose<List<TrendingService>>((ref) {
  final repo = ref.read(trendingRepositoryProvider);
  return repo.fetchTrendingServices();
});
