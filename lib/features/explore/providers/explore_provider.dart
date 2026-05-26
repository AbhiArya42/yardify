import 'package:flutter_riverpod/flutter_riverpod.dart';

// ---------------- MODEL ----------------
class ExploreItem {
  final String title;
  final String icon;
  final String category; // Home, Cabs, Events, Hotels

  ExploreItem({
    required this.title,
    required this.icon,
    required this.category,
  });
}

// ---------------- DATA (Mock API) ----------------
final _allItems = <ExploreItem>[
  // Home
  ExploreItem(title: 'Plumber', icon: 'assets/icons/plumber.png', category: 'Home Services'),
  ExploreItem(title: 'Electrician', icon: 'assets/icons/electrician.png', category: 'Home Services'),
  ExploreItem(title: 'Cleaner', icon: 'assets/icons/Cleaner.png', category: 'Home Services'),
  ExploreItem(title: 'Gardener', icon: 'assets/icons/Gardener.png', category: 'Home Services'),
  ExploreItem(title: 'Painter', icon: 'assets/icons/Painter.png', category: 'Home Services'),
  ExploreItem(title: 'Carpenter', icon: 'assets/icons/carpenter.png', category: 'Home Services'),
  ExploreItem(title: 'Pest Control', icon: 'assets/icons/_Pest.png', category: 'Home Services'),
  ExploreItem(title: 'Tuition Tutor', icon: 'assets/icons/_Teacher.png', category: 'Home Services'),
  ExploreItem(title: 'Mineral Water', icon: 'assets/icons/Water.png', category: 'Home Services'),


  // Cabs
  ExploreItem(title: 'Bike', icon: 'assets/icons/Bike.png', category: 'Cabs'),
  ExploreItem(title: 'Toto', icon: 'assets/icons/Toto.png', category: 'Cabs'),
  ExploreItem(title: 'Auto', icon: 'assets/icons/Auto.png', category: 'Cabs'),
  ExploreItem(title: 'Sedan', icon: 'assets/icons/cab.png', category: 'Cabs'),
  ExploreItem(title: 'SUV', icon: 'assets/icons/SUV.png', category: 'Cabs'),
  ExploreItem(title: 'Pik-Up', icon: 'assets/icons/Pikup.png', category: 'Cabs'),
  ExploreItem(title: 'Tractor', icon: 'assets/icons/Tractor.png', category: 'Cabs'),
  ExploreItem(title: 'Bus', icon: 'assets/icons/Bus.png', category: 'Cabs'),
  ExploreItem(title: 'Rath', icon: 'assets/icons/Rath.png', category: 'Cabs'),


  // Events
  ExploreItem(title: 'Sound', icon: 'assets/icons/Sound.png', category: 'Events'),
  ExploreItem(title: 'Photographer', icon: 'assets/icons/Photographer.png', category: 'Events'),
  ExploreItem(title: 'Waiter', icon: 'assets/icons/catering.png', category: 'Events'),
  ExploreItem(title: 'Decorator', icon: 'assets/icons/Decorator.png', category: 'Events'),
  ExploreItem(title: 'Tent House', icon: 'assets/icons/Tent.png', category: 'Events'),
  ExploreItem(title: 'Chef', icon: 'assets/icons/Chef.png', category: 'Events'),
  ExploreItem(title: 'Jaimala Stage', icon: 'assets/icons/Jaimala.png', category: 'Events'),


  // Hotels
  ExploreItem(title: '5-star', icon: 'assets/icons/5-star.png', category: 'Hotels'),
  ExploreItem(title: '4-star', icon: 'assets/icons/4-star.png', category: 'Hotels'),
  ExploreItem(title: '3-star', icon: 'assets/icons/3-star.png', category: 'Hotels'),
  ExploreItem(title: 'Guest House', icon: 'assets/icons/Guest.png', category: 'Hotels'),
  ExploreItem(title: 'PG', icon: 'assets/icons/PG.png', category: 'Hotels'),


  // Rentals
  ExploreItem(title: '3-BHK', icon: 'assets/icons/3BHK.png', category: 'Rentals'),
  ExploreItem(title: '2-BHK', icon: 'assets/icons/2BHK.png', category: 'Rentals'),
  ExploreItem(title: '1-BHK', icon: 'assets/icons/1BHK.png', category: 'Rentals'),


  // Professionals
  ExploreItem(title: 'Book a Driver', icon: 'assets/icons/Driver.png', category: 'Professionals'),
  ExploreItem(title: 'Technology', icon: 'assets/icons/Technology.png', category: 'Professionals'),
  ExploreItem(title: 'Legal & finance', icon: 'assets/icons/Legal.png', category: 'Professionals'),
  ExploreItem(title: 'Estate Agent', icon: 'assets/icons/Estate.png', category: 'Professionals'),
  ExploreItem(title: 'Massage & Spa', icon: 'assets/icons/Massage.png', category: 'Professionals'),
  ExploreItem(title: 'Yoga Trainer', icon: 'assets/icons/Yoga.png', category: 'Professionals'),
  ExploreItem(title: 'Tattoo artist', icon: 'assets/icons/Tattoo.png', category: 'Professionals'),
  ExploreItem(title: 'Physiotherapist visit', icon: 'assets/icons/Physiotherapist.png', category: 'Professionals'),


];

// ---------------- STATE ----------------

// 🔹 Default tab = All
final exploreCategoryProvider = StateProvider<String>((ref) => 'Home Services');

// 🔹 Search text
final exploreSearchProvider = StateProvider<String>((ref) => '');

// 🔹 Filtered list (CATEGORY + SEARCH)
final exploreItemsProvider = Provider<List<ExploreItem>>((ref) {
  final selectedCategory = ref.watch(exploreCategoryProvider);
  final query = ref.watch(exploreSearchProvider).toLowerCase().trim();

  return _allItems.where((item) {
    final matchesSearch =
        query.isEmpty || item.title.toLowerCase().contains(query);

    // 🔑 PRODUCTION LOGIC
    // Search active → global search (ignore category)
    if (query.isNotEmpty) {
      return matchesSearch;
    }

    // No search → category based filtering
    return item.category == selectedCategory;
  }).toList();
});

