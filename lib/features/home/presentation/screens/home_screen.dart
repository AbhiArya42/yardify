import 'package:flutter/material.dart';
import 'package:bookingyard/core/widgets/app_header.dart';
import '../../../../core/theme/app_colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bookingyard/shared/bottom_nav_provider.dart';
import 'package:bookingyard/features/explore/presentation/providers/explore_focus_provider.dart';
import 'package:bookingyard/features/explore/presentation/providers/explore_provider.dart';
import 'package:bookingyard/features/home/presentation/widgets/trending_carousel.dart';
import 'package:bookingyard/features/explore/presentation/providers/explore_scroll_target_provider.dart';


class HomeScreen extends ConsumerWidget  {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [

            /* ================= REUSABLE FIXED HEADER ================= */
            const AppHeader(),

            /* ================= SCROLLABLE BODY ================= */
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList(
                delegate: SliverChildListDelegate(
                  [
                    const SizedBox(height: 16),
                    const _GreetingSection(),
                    const SizedBox(height: 20),
                    const _SearchBar(),
                    const SizedBox(height: 20),
                    const _OfferCard(),
                    const SizedBox(height: 28),
                    const _CategoryHeader(),
                    const _StatsSection(),
                    const SizedBox(height: 24),
                    const _TopVendorsSection(),
                    const SizedBox(height: 30),
                    const _WhyBookingYardSection(),
                    const SizedBox(height: 30),
                    const _BecomeVendorSection(),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          '🔥 Trending Services',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Consumer(
                          builder: (context, ref, _) {
                            return InkWell(
                              onTap: () {
                                ref.read(bottomNavIndexProvider.notifier).state = 1;
                                ref.read(exploreScrollTargetProvider.notifier).state =
                                    ExploreScrollTarget.trendingOnly;
                              },
                              child: const Text(
                                'See All',
                                style: TextStyle(
                                  color: AppColors.primaryBlue,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),


                    const SizedBox(height: 16),
                    TrendingCarousel(),
                    const SizedBox(height: 30),
                  ],

                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}

/* ================= GREETING ================= */

class _GreetingSection extends StatelessWidget {
  const _GreetingSection();

  @override
  Widget build(BuildContext context) {
    final secondaryText = Theme.of(context).textTheme.bodySmall?.color;
    final headline = Theme.of(context).textTheme.headlineSmall;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hey, Abhishek 👋',
          style: TextStyle(
            color: secondaryText,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'What do you need today?',
          style: headline?.copyWith(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            height: 1.2,
          ),
        ),
      ],
    );
  }
}

/* ================= SEARCH BAR ================= */

class _SearchBar extends ConsumerWidget {
  const _SearchBar();


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLight = Theme
        .of(context)
        .brightness == Brightness.light;
    final hintColor = Theme
        .of(context)
        .textTheme
        .bodySmall
        ?.color;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        ref.read(bottomNavIndexProvider.notifier).state = 1;
        ref.read(exploreSearchFocusProvider.notifier).state = true;
      },

      child: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: isLight ? const Color(0xFFF3F4F6) : AppColors.darkCard,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            const Icon(Icons.search, color: AppColors.primaryBlue),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Search services, vendors...',
                style: TextStyle(
                  color: hintColor,
                  fontSize: 14,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.primaryBlue.withValues(
                  alpha: isLight ? 0.1 : 1,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Quick',
                style: TextStyle(
                  color: isLight
                      ? AppColors.primaryBlue
                      : Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ================= OFFER CARD ================= */

class _OfferCard extends StatelessWidget {
  const _OfferCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1E88FF),
            Color(0xFF1565C0),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              '🎁 Limited Offer',
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            '20% Off First Booking!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Use code FIRST20 at checkout',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 44,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white.withValues(alpha: 0.25),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: () {},
              child: const Text(
                'Book Now →',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/* ================= CATEGORY HEADER + GRID ================= */

class _CategoryHeader extends StatelessWidget {
  const _CategoryHeader();

  @override
  Widget build(BuildContext context) {
    final titleColor = Theme.of(context).textTheme.titleMedium?.color;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Categories',
              style: TextStyle(
                color: titleColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'See All',
              style: TextStyle(
                color: AppColors.primaryBlue,
                fontSize: 14,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            childAspectRatio: 0.95,
          ),
          itemBuilder: (context, index) {
            final item = _categories[index];
            return _CategoryGridItem(item: item);
          },
        ),
        const SizedBox(height: 30),
      ],
    );
  }
}

/* ================= CATEGORY GRID ITEM ================= */

class _CategoryGridItem extends ConsumerWidget {
  final _Category item;

  const _CategoryGridItem({required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textColor = Theme.of(context).textTheme.bodySmall?.color;

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        // 🔥 Navigate to Explore
        ref.read(bottomNavIndexProvider.notifier).state = 1;

        // 🔥 Select correct category
        ref.read(exploreCategoryProvider.notifier).state = item.title;
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: constraints.maxHeight * 0.6,
                child: Center(
                  child: Container(
                    height: 54,
                    width: 54,
                    decoration: BoxDecoration(
                      color: item.color.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      item.icon,
                      color: item.color,
                      size: 26,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: constraints.maxHeight * 0.25,
                child: Center(
                  child: Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}


/* ================= CATEGORY DATA ================= */

class _Category {
  final IconData icon;
  final String title;
  final Color color;

  const _Category({
    required this.icon,
    required this.title,
    required this.color,
  });
}

const List<_Category> _categories = [
  _Category(icon: Icons.home, title: 'Home Services', color: AppColors.primaryBlue),
  _Category(icon: Icons.directions_car, title: 'Cabs', color: Colors.green),
  _Category(icon: Icons.event, title: 'Events', color: Colors.purple),
  _Category(icon: Icons.hotel, title: 'Hotels', color: Colors.orange),
  _Category(icon: Icons.home_work, title: 'Rentals', color: Colors.redAccent),
  _Category(icon: Icons.engineering, title: 'Professionals', color: Colors.cyan),
  _Category(icon: Icons.spa, title: 'Beauty', color: Colors.pinkAccent),
  _Category(icon: Icons.restaurant, title: 'Catering', color: Colors.deepOrange),
];


/* ================= STATS / TRUST SECTION ================= */

class _StatsSection extends StatelessWidget {
  const _StatsSection();

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),

        // 🔥 THEME BASED BACKGROUND
        color: isLight
            ? const Color(0xFFF1F5F9) // light grey
            : const Color(0xFF0B1C2C), // deep blue dark

        // subtle border (premium feel)
        border: Border.all(
          color: isLight
              ? Colors.grey.withValues(alpha: 0.2)
              : Colors.white.withValues(alpha: 0.05),
        ),
      ),
      child: Column(
        children: [

          /* ================= TRENDING TAG ================= */

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Trending Services:",
                style: TextStyle(
                  color: isLight
                      ? Colors.grey[600]
                      : Colors.white70,
                  fontSize: 14,
                ),
              ),
              const SizedBox(width: 10),

              _pill("AC Repair", isLight),
            ],
          ),

          const SizedBox(height: 16),

          /* ================= PILLS ================= */

          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: [
              _pill("Plumbing", isLight),
              _pill("Cleaning", isLight),
              _pill("Electrical", isLight),
            ],
          ),

          const SizedBox(height: 22),

          /* ================= STATS ================= */

          Row(
            children: [
              Expanded(
                child: _statItem("50K+", "Happy\nCustomers", isLight),
              ),
              Expanded(
                child: _statItem("1000+", "Verified Pros", isLight),
              ),
              Expanded(
                child: _statItem("4.9", "Average Rating", isLight),
              ),
            ],
          ),

          const SizedBox(height: 18),

          /* ================= SCROLL ================= */

          Column(
            children: [
              Text(
                "SCROLL",
                style: TextStyle(
                  fontSize: 11,
                  letterSpacing: 1.2,
                  color: isLight
                      ? Colors.grey[600]
                      : Colors.white60,
                ),
              ),
              const SizedBox(height: 4),
              Icon(
                Icons.keyboard_arrow_down,
                size: 18,
                color: isLight
                    ? Colors.grey[600]
                    : Colors.white60,
              ),
            ],
          ),
        ],
      ),
    );
  }

  /* ================= PILL ================= */

  Widget _pill(String text, bool isLight) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isLight
            ? Colors.blue.withValues(alpha: 0.1)
            : Colors.blue.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isLight
              ? Colors.blue[700]
              : Colors.lightBlueAccent,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _statItem(String value, String label, bool isLight) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: 28, // 🔥 FIXED HEIGHT ensures same alignment
          child: Center(
            child: Text(
              value,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: isLight ? Colors.black : Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12,
            height: 1.3,
            color: isLight
                ? Colors.grey[600]
                : Colors.white60,
          ),
        ),
      ],
    );
  }
}

/* ================= WHY BOOKINGYARD ================= */

class _WhyBookingYardSection extends StatelessWidget {
  const _WhyBookingYardSection();

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /* ================= TITLE ================= */

        Text(
          "Why BookingYard?",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: isLight ? Colors.black : Colors.white,
          ),
        ),

        const SizedBox(height: 16),

        /* ================= GRID ================= */

        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          childAspectRatio: 0.9,
          children: [

            _featureCard(
              icon: Icons.flash_on,
              title: "30 Min Service",
              subtitle: "Quick response for all needs.",
              isLight: isLight,
            ),

            _featureCard(
              icon: Icons.shield_outlined,
              title: "No Hidden Charges",
              subtitle: "Transparent pricing, no surprises.",
              isLight: isLight,
            ),

            _featureCard(
              icon: Icons.handshake_outlined,
              title: "Direct Deal",
              subtitle: "No intermediaries, fair interactions.",
              isLight: isLight,
            ),

            _featureCard(
              icon: Icons.favorite_border,
              title: "Health Insurance",
              subtitle: "We care for vendor well-being.",
              isLight: isLight,
            ),
          ],
        ),

        const SizedBox(height: 20),

        /* ================= QUALITY CARD ================= */

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: LinearGradient(
              colors: isLight
                  ? [
                const Color(0xFF3B82F6),
                const Color(0xFF1D4ED8),
              ]
                  : [
                const Color(0xFF2563EB),
                const Color(0xFF1E3A8A),
              ],
            ),
          ),
          child: Row(
            children: [

              /* ICON */
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.verified_outlined,
                  color: Colors.white,
                ),
              ),

              const SizedBox(width: 14),

              /* TEXT */
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "100% Quality Assured",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Not satisfied? We offer a 6-hour warranty.",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /* ================= FEATURE CARD ================= */

  Widget _featureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isLight,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: isLight
            ? const Color(0xFFF3F4F6)
            : const Color(0xFF0F172A),
        border: Border.all(
          color: isLight
              ? Colors.grey.withValues(alpha: 0.15)
              : Colors.white.withValues(alpha: 0.05),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /* ICON */
          Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              color: Colors.blue.withValues(alpha: isLight ? 0.1 : 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.blue, size: 22),
          ),

          const SizedBox(height: 12),

          /* TITLE */
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isLight ? Colors.black : Colors.white,
            ),
          ),

          const SizedBox(height: 6),

          /* SUBTITLE (FIXED) */
          Expanded(
            child: Text(
              subtitle,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                color: isLight
                    ? Colors.grey[600]
                    : Colors.white60,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


/// ================= TOP VENDORS SECTION =================

/* ================= TOP VENDORS ================= */

class _TopVendorsSection extends StatelessWidget {
  const _TopVendorsSection();

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;

    final vendors = [
      VendorModel(
        name: "Royal Events",
        category: "Event Planning",
        rating: 4.9,
        reviews: 234,
        location: "Andheri, Mumbai",
        image: "https://i.pinimg.com/236x/8e/07/80/8e078013204d0cc9876e9edbb1fd3f85.jpg",
      ),
      VendorModel(
        name: "Sparkle Clean",
        category: "Home Cleaning",
        rating: 4.8,
        reviews: 567,
        location: "Bandra, Mumbai",
        image: "https://images.unsplash.com/photo-1581578731548-c64695cc6952",
      ),
      VendorModel(
        name: "Lens Masters",
        category: "Photography",
        rating: 4.9,
        reviews: 189,
        location: "Powai, Mumbai",
        image: "https://images.unsplash.com/photo-1516035069371-29a1b244cc32",
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /* ================= HEADER ================= */

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Top Vendors",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isLight ? Colors.black : Colors.white,
              ),
            ),
            const Text(
              "See All",
              style: TextStyle(
                color: AppColors.primaryBlue,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        /* ================= LIST ================= */

        Column(
          children: vendors
              .map((vendor) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: _vendorCard(vendor, isLight),
          ))
              .toList(),
        ),
      ],
    );
  }

  /* ================= CARD ================= */

  Widget _vendorCard(VendorModel vendor, bool isLight) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),

        // 🔥 DARK MODE GRADIENT
        gradient: isLight
            ? null
            : const LinearGradient(
          colors: [
            Color(0xFF0F172A),
            Color(0xFF020617),
          ],
        ),

        color: isLight ? const Color(0xFFF3F4F6) : null,

        border: Border.all(
          color: isLight
              ? Colors.grey.withValues(alpha: 0.15)
              : Colors.white.withValues(alpha: 0.05),
        ),
      ),
      child: Row(
        children: [

          /* IMAGE + VERIFIED */
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.network(
                  vendor.image,
                  height: 60,
                  width: 60,
                  fit: BoxFit.cover,
                ),
              ),

              Positioned(
                bottom: -2,
                right: -2,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.verified,
                    size: 14,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(width: 12),

          /* DETAILS */
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  vendor.name,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: isLight ? Colors.black : Colors.white,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  vendor.category,
                  style: TextStyle(
                    fontSize: 13,
                    color: isLight
                        ? Colors.grey[600]
                        : Colors.white60,
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [

                    /* RATING */
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.orange.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.star,
                              size: 14, color: Colors.orange),
                          const SizedBox(width: 4),
                          Text(
                            "${vendor.rating}",
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            "(${vendor.reviews})",
                            style: TextStyle(
                              fontSize: 11,
                              color: isLight
                                  ? Colors.grey[600]
                                  : Colors.white60,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 10),

                    /* LOCATION */
                    Expanded(
                      child: Row(
                        children: [
                          Icon(Icons.location_on,
                              size: 14,
                              color: isLight
                                  ? Colors.grey[600]
                                  : Colors.white60),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              vendor.location,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                color: isLight
                                    ? Colors.grey[600]
                                    : Colors.white60,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/* ================= MODEL (API READY) ================= */

class VendorModel {
  final String name;
  final String category;
  final double rating;
  final int reviews;
  final String location;
  final String image;

  VendorModel({
    required this.name,
    required this.category,
    required this.rating,
    required this.reviews,
    required this.location,
    required this.image,
  });

  // 🔥 API READY
  factory VendorModel.fromJson(Map<String, dynamic> json) {
    return VendorModel(
      name: json['name'],
      category: json['category'],
      rating: json['rating'].toDouble(),
      reviews: json['reviews'],
      location: json['location'],
      image: json['image'],
    );
  }
}


/* ================= BECOME VENDOR CTA ================= */

class _BecomeVendorSection extends StatelessWidget {
  const _BecomeVendorSection();

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),

        // 🔥 DARK MODE GRADIENT
        gradient: isLight
            ? null
            : const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF020617),
            Color(0xFF0F172A),
          ],
        ),

        color: isLight ? const Color(0xFFF8FAFC) : null,

        border: Border.all(
          color: isLight
              ? Colors.grey.withValues(alpha: 0.2)
              : Colors.white.withValues(alpha: 0.05),
        ),
      ),
      child: Column(
        children: [

          /* ================= ICON ================= */

          Container(
            height: 70,
            width: 70,
            decoration: BoxDecoration(
              color: isLight
                  ? Colors.blue.withValues(alpha: 0.1)
                  : Colors.blue.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.work_outline,
              size: 32,
              color: Colors.blue,
            ),
          ),

          const SizedBox(height: 20),

          /* ================= TITLE ================= */

          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              children: [
                TextSpan(
                  text: "Are You a Service\n",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isLight ? Colors.black : Colors.white,
                  ),
                ),
                const TextSpan(
                  text: "Professional?",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryBlue,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          /* ================= DESCRIPTION ================= */

          Text(
            "Grow your business with BookingYard. Get access to thousands of customers, manage bookings easily, and earn more.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              height: 1.5,
              color: isLight
                  ? Colors.grey[700]
                  : Colors.white60,
            ),
          ),

          const SizedBox(height: 18),

          /* ================= FEATURES ================= */

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              _FeaturePoint(text: "Zero commission for first month"),
              SizedBox(height: 8),
              _FeaturePoint(text: "Weekly payouts"),
              SizedBox(height: 8),
              _FeaturePoint(text: "Free training"),
            ],
          ),

          const SizedBox(height: 24),

          /* ================= BUTTON ================= */

          InkWell(
            borderRadius: BorderRadius.circular(30),
            onTap: () {
              // 🔥 NAVIGATION / API CALL READY
              // Example:
              // Navigator.push(context, MaterialPageRoute(builder: (_) => VendorSignupScreen()));

              // print("Become Vendor Clicked");
            },
            child: Container(
              width: double.infinity,
              height: 52,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),

                border: Border.all(
                  color: AppColors.primaryBlue,
                  width: 1.5,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    "Become a Vendor",
                    style: TextStyle(
                      color: AppColors.primaryBlue,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 8),
                  Icon(
                    Icons.arrow_forward,
                    color: AppColors.primaryBlue,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/* ================= FEATURE POINT ================= */

class _FeaturePoint extends StatelessWidget {
  final String text;

  const _FeaturePoint({required this.text});

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Icon(Icons.task_alt, color: Colors.green, size: 18),
        const SizedBox(width: 10),

        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13,
              color: isLight ? Colors.black : Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}