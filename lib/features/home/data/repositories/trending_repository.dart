import '../models/trending_service_model.dart';

class TrendingRepository {
  Future<List<TrendingService>> fetchTrendingServices() async {
    // 🔥 later: API call
    await Future.delayed(const Duration(milliseconds: 400));

    return const [
      TrendingService(
        id: '1',
        title: 'Home Deep Cleaning',
        category: 'Home Services',
        image: 'assets/images/trending/cleaning.jpg',
        rating: 4.9,
        duration: '3-4 hours',
        location: 'Pan Mumbai',
        price: 499,
      ),
      TrendingService(
        id: '2',
        title: 'AC Service & Repair',
        category: 'Appliances',
        image: 'assets/images/trending/_ac.jpg',
        rating: 4.7,
        duration: '1-2 hours',
        location: 'Andheri West',
        price: 699,
      ),
      TrendingService(
        id: '1',
        title: 'Home Deep Cleaning',
        category: 'Home Services',
        image: 'assets/images/trending/cleaning.jpg',
        rating: 4.9,
        duration: '3-4 hours',
        location: 'Pan Mumbai',
        price: 499,
      ),
      TrendingService(
        id: '1',
        title: 'Home Deep Cleaning',
        category: 'Home Services',
        image: 'assets/images/trending/cleaning.jpg',
        rating: 4.9,
        duration: '3-4 hours',
        location: 'Pan Mumbai',
        price: 499,
      ),
      TrendingService(
        id: '2',
        title: 'AC Service & Repair',
        category: 'Appliances',
        image: 'assets/images/trending/_ac.jpg',
        rating: 4.7,
        duration: '1-2 hours',
        location: 'Andheri West',
        price: 699,
      ),
      TrendingService(
        id: '1',
        title: 'Home Deep Cleaning',
        category: 'Home Services',
        image: 'assets/images/trending/cleaning.jpg',
        rating: 4.9,
        duration: '3-4 hours',
        location: 'Pan Mumbai',
        price: 499,
      ),

      // more…
    ];
  }
}
