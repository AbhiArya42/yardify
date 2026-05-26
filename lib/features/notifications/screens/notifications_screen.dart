import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bookingyard/core/theme/app_colors.dart';
import '../providers/notification_tab_provider.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeTab = ref.watch(notificationTabProvider);

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF050B14) : Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _Header(isDark: isDark),
            const SizedBox(height: 16),
            _Tabs(isDark: isDark),
            const SizedBox(height: 1),
            _EmptyState(isDark: isDark, tab: activeTab),
          ],
        ),
      ),
    );
  }
}


class _Header extends StatelessWidget {
  final bool isDark;
  const _Header({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Row(
        children: [
          /// 🔙 BACK BUTTON
          IconButton(
            icon: Icon(
              Icons.arrow_back_ios_new,
              size: 20,
              color: isDark ? Colors.white : Colors.black,
            ),
            onPressed: () => Navigator.pop(context),
          ),

          const SizedBox(width: 4),

          /// 🔔 ICON
          CircleAvatar(
            backgroundColor:
            AppColors.primaryBlue.withValues(alpha: 0.15),
            child: const Icon(
              Icons.notifications_none,
              color: AppColors.primaryBlue,
            ),
          ),

          const SizedBox(width: 12),

          /// TITLE
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Notifications',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'All caught up!',
                style: TextStyle(
                  fontSize: 13,
                  color: isDark ? Colors.white54 : Colors.grey,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}



class _Tabs extends ConsumerWidget {
  final bool isDark;
  const _Tabs({required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final active = ref.watch(notificationTabProvider);

    final tabs = [
      NotificationTab.all,
      NotificationTab.unread,
      NotificationTab.bookings,
      NotificationTab.promos,
    ];

    final activeIndex = tabs.indexOf(active);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF0B1220)
            : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(26),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tabWidth = constraints.maxWidth / tabs.length;

          return Stack(
            children: [

              /// 🔵 Sliding Animated Indicator
              AnimatedPositioned(
                duration: const Duration(milliseconds: 280),
                curve: Curves.easeInOut,
                left: tabWidth * activeIndex,
                top: 0,
                bottom: 0,
                width: tabWidth,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue,
                    borderRadius: BorderRadius.circular(22),
                  ),
                ),
              ),

              /// 📝 Tabs Row
              Row(
                children: tabs.map((tab) {
                  final isActive = tab == active;
                  final index = tabs.indexOf(tab);

                  return Expanded(
                    child: GestureDetector(
                      onTap: () => ref
                          .read(notificationTabProvider.notifier)
                          .state = tab,
                      behavior: HitTestBehavior.opaque,
                      child: Container(
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 200),
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                            color: isActive
                                ? Colors.white
                                : (isDark
                                ? Colors.white54
                                : Colors.grey.shade600),
                          ),
                          child: Text(_label(tab)),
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

  String _label(NotificationTab tab) {
    switch (tab) {
      case NotificationTab.all:
        return 'All';
      case NotificationTab.unread:
        return 'Unread';
      case NotificationTab.bookings:
        return 'Bookings';
      case NotificationTab.promos:
        return 'Promos';
    }
  }
}






class _EmptyState extends StatelessWidget {
  final bool isDark;
  final NotificationTab tab;

  const _EmptyState({required this.isDark, required this.tab});

  @override
  Widget build(BuildContext context) {
    String subtitle = tab == NotificationTab.unread
        ? "You're all caught up!"
        : "You'll see notifications here when you get them";

    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 34,
            backgroundColor: isDark
                ? Colors.white.withValues(alpha: 0.05)
                : Colors.black.withValues(alpha: 0.05),
            child: Icon(
              Icons.notifications_none,
              size: 32,
              color: isDark
                  ? Colors.white54
                  : Colors.grey.shade500,
            ),
          ),

          const SizedBox(height: 20),
          const Text(
            'No notifications',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 13,
              color: isDark ? Colors.white54 : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
