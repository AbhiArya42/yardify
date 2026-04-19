import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bookingyard/core/theme/app_colors.dart';
import 'package:bookingyard/core/theme/theme_mode_provider.dart';
import 'package:bookingyard/features/location/presentation/providers/location_provider.dart';
import 'package:bookingyard/features/location/presentation/widgets/location_bottom_sheet.dart';
import 'package:bookingyard/features/auth/presentation/providers/auth_state_provider.dart';
import 'package:bookingyard/features/notifications/presentation/screens/notifications_screen.dart';
import 'package:bookingyard/features/profile/presentation/screens/guest_profile_screen.dart';



class AppHeader extends ConsumerWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final isLight = Theme.of(context).brightness == Brightness.light;
    final location = ref.watch(selectedLocationProvider);


    final iconColor = Theme.of(context).iconTheme.color;
    final primaryText = Theme.of(context).textTheme.bodyMedium?.color;
    final secondaryText = Theme.of(context).textTheme.bodySmall?.color;

    return SliverAppBar(
      pinned: true,
      elevation: 0,
      automaticallyImplyLeading: false,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      titleSpacing: 0,

      /// 🔹 Light theme shadow
      flexibleSpace: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,

          // ☀️ Light → shadow
          boxShadow: isLight
              ? [
            BoxShadow(
              color: Colors.blue.withValues(alpha: 0.2),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ]
              : null,

          // 🌙 Dark → subtle bottom border
          border: !isLight
              ? Border(
            bottom: BorderSide(
              color: Colors.white.withValues(alpha: 0.06),
              width: 1,
            ),
          )
              : null,
        ),
      ),


      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// 📍 LOCATION
            GestureDetector(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (_) => const LocationBottomSheet(),
                );
              },
              child: Row(
                children: [
                  const Icon(
                    Icons.location_on,
                    color: AppColors.primaryBlue,
                  ),
                  const SizedBox(width: 6),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Your Location',
                        style: TextStyle(
                          color: secondaryText,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        location, // ✅ LIVE LOCATION
                        style: TextStyle(
                          color: primaryText,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),


            /// 🌙 🔔 ACTIONS
            Row(
              children: [
                IconButton(
                  icon: Icon(
                    themeMode == ThemeMode.dark
                        ? Icons.light_mode      // tap → light
                        : Icons.dark_mode,      // tap → dark
                    color: iconColor,
                  ),
                  onPressed: () {
                    ref.read(themeModeProvider.notifier).toggleTheme();
                  },
                ),

                const SizedBox(width: 4),

                /// 🔔 NOTIFICATION BUTTON (LOGIN CHECK)
                GestureDetector(
                  onTap: () {
                    final auth = ref.read(authStateProvider).value;

                    if (auth != null) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const NotificationsScreen(),
                        ),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const GuestProfileScreen(),
                        ),
                      );
                    }
                  },
                  child: Icon(
                    Icons.notifications_none,
                    color: iconColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
