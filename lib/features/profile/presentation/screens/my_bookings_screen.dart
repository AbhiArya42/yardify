import 'package:flutter/material.dart';
import 'package:bookingyard/core/theme/app_colors.dart';
import 'package:bookingyard/core/widgets/app_header.dart';

enum BookingTab { upcoming, completed, cancelled }

/// ✅ Dart 2 compatible model (Record replacement)
class BookingStatusData {
  final String text;
  final Color color;
  final IconData icon;

  const BookingStatusData({
    required this.text,
    required this.color,
    required this.icon,
  });
}

class MyBookingsScreen extends StatefulWidget {
  const MyBookingsScreen({super.key});

  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> {
  BookingTab _currentTab = BookingTab.upcoming;

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    final primaryText = Theme.of(context).textTheme.bodyMedium?.color;
    final secondaryText = Theme.of(context).textTheme.bodySmall?.color;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // ✅ UNIVERSAL HEADER (SLIVER SAFE)
            const AppHeader(),

            // ================= TITLE + TABS =================
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'My Bookings',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'Track all your service bookings',
                      style: TextStyle(color: secondaryText),
                    ),
                  ),

                  const SizedBox(height: 16),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: _tabBar(isLight),
                  ),

                  const SizedBox(height: 12),
                ],
              ),
            ),

            // ================= TAB CONTENT =================
            SliverFillRemaining(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                child: _buildTabContent(primaryText, secondaryText),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= TAB BAR =================
  Widget _tabBar(bool isLight) {
    final tabs = BookingTab.values;
    final activeIndex = tabs.indexOf(_currentTab);

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: isLight ? const Color(0xFFF1F3F6) : AppColors.darkCard,
        borderRadius: BorderRadius.circular(14),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tabWidth = constraints.maxWidth / tabs.length;

          return Stack(
            children: [

              /// 🔵 Sliding Indicator (UI untouched, same color logic)
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                left: tabWidth * activeIndex,
                top: 0,
                bottom: 0,
                width: tabWidth,
                child: Container(
                  margin: const EdgeInsets.all(0),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              /// Tabs Row (UNCHANGED STYLE)
              Row(
                children: tabs.map((tab) {
                  final selected = _currentTab == tab;

                  return Expanded(
                    child: GestureDetector(
                      onTap: () =>
                          setState(() => _currentTab = tab),
                      behavior: HitTestBehavior.opaque,
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        alignment: Alignment.center,
                        child: AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 200),
                          style: TextStyle(
                            color: selected
                                ? AppColors.primaryBlue
                                : Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.color,
                            fontWeight: FontWeight.w600,
                          ),
                          child: Text(_tabTitle(tab)),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          );
        },
      ),
    );
  }


  // ================= TAB CONTENT =================
  Widget _buildTabContent(Color? primary, Color? secondary) {
    return ListView(
      key: ValueKey(_currentTab),
      padding: const EdgeInsets.all(16),
      children: [
        if (_currentTab == BookingTab.upcoming) ...[
          _bookingCard(
            title: 'Home Deep Cleaning',
            vendor: 'Sparkle Clean Co.',
            date: 'Jan 15, 2025',
            time: '10:00 AM',
            price: '₹499',
            status: BookingTab.upcoming,
            image: 'assets/images/cleaning.webp',
            primary: primary,
            secondary: secondary,
          ),
          _bookingCard(
            title: 'Wedding Photography',
            vendor: 'Lens Masters Studio',
            date: 'Feb 20, 2025',
            time: '9:00 AM',
            price: '₹25000',
            status: BookingTab.upcoming,
            image: 'assets/images/wedding.webp',
            primary: primary,
            secondary: secondary,
          ),
        ],

        if (_currentTab == BookingTab.completed)
          _bookingCard(
            title: 'AC Service',
            vendor: 'CoolTech Services',
            date: 'Dec 28, 2024',
            time: '2:00 PM',
            price: '₹399',
            status: BookingTab.completed,
            image: 'assets/images/ac.webp',
            primary: primary,
            secondary: secondary,
          ),

        if (_currentTab == BookingTab.cancelled)
          _bookingCard(
            title: 'Birthday Party',
            vendor: 'Royal Events',
            date: 'Dec 10, 2024',
            time: '5:00 PM',
            price: '₹15000',
            status: BookingTab.cancelled,
            image: 'assets/images/birthday.webp',
            primary: primary,
            secondary: secondary,
          ),
      ],
    );
  }

  // ================= BOOKING CARD =================
  Widget _bookingCard({
    required String title,
    required String vendor,
    required String date,
    required String time,
    required String price,
    required BookingTab status,
    required String image,
    Color? primary,
    Color? secondary,
  }) {
    final statusData = _statusData(status);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.light
            ? Colors.white
            : AppColors.darkCard,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.asset(
                  image,
                  height: 58,
                  width: 58,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      vendor,
                      style: TextStyle(color: secondary, fontSize: 12),
                    ),
                  ],
                ),
              ),
              _statusChip(statusData),
            ],
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              Icon(Icons.calendar_today, size: 14, color: secondary),
              const SizedBox(width: 6),
              Text(date, style: TextStyle(color: secondary, fontSize: 12)),
              const SizedBox(width: 14),
              Icon(Icons.access_time, size: 14, color: secondary),
              const SizedBox(width: 6),
              Text(time, style: TextStyle(color: secondary, fontSize: 12)),
            ],
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              Text(
                'Total: $price',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: primary,
                ),
              ),
              const Spacer(),
              Text(
                'View Details',
                style: TextStyle(
                  color: AppColors.primaryBlue,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 4),
              const Icon(Icons.chevron_right,
                  color: AppColors.primaryBlue),
            ],
          ),
        ],
      ),
    );
  }

  // ================= STATUS =================
  BookingStatusData _statusData(BookingTab tab) {
    switch (tab) {
      case BookingTab.upcoming:
        return const BookingStatusData(
          text: 'Upcoming',
          color: Colors.blue,
          icon: Icons.info_outline,
        );
      case BookingTab.completed:
        return const BookingStatusData(
          text: 'Completed',
          color: Colors.green,
          icon: Icons.check_circle_outline,
        );
      case BookingTab.cancelled:
        return const BookingStatusData(
          text: 'Cancelled',
          color: Colors.red,
          icon: Icons.cancel_outlined,
        );
    }
  }

  Widget _statusChip(BookingStatusData data) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: data.color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(data.icon, size: 14, color: data.color),
          const SizedBox(width: 4),
          Text(
            data.text,
            style: TextStyle(
              color: data.color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  String _tabTitle(BookingTab tab) {
    switch (tab) {
      case BookingTab.upcoming:
        return 'Upcoming';
      case BookingTab.completed:
        return 'Completed';
      case BookingTab.cancelled:
        return 'Cancelled';
    }
  }
}
