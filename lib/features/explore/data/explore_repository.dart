import 'models/vendor_model.dart';

class ExploreRepository {
  final List<VendorModel> _vendors = [
    VendorModel(
      id: '1',
      name: 'Plumber',
      category: 'Home',
      icon: 'assets/icons/plumber.png',
      distanceKm: 1.2,
    ),
    VendorModel(
      id: '2',
      name: 'Electrician',
      category: 'Home',
      icon: 'assets/icons/electrician.png',
      distanceKm: 2.0,
    ),
    VendorModel(
      id: '3',
      name: 'DJ',
      category: 'Events',
      icon: 'assets/icons/dj.png',
      distanceKm: 3.5,
    ),
    VendorModel(
      id: '4',
      name: 'Catering',
      category: 'Events',
      icon: 'assets/icons/catering.png',
      distanceKm: 4.1,
    ),
  ];

  Future<List<VendorModel>> fetchVendors({
    required String category,
    required String query,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));

    return _vendors.where((v) {
      final matchCategory =
          category == 'all' || v.category == category;
      final matchQuery =
      v.name.toLowerCase().contains(query.toLowerCase());

      return matchCategory && matchQuery;
    }).toList();
  }
}
