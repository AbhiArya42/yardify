import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:bookingyard/core/widgets/app_bottom_nav_bar.dart';
import 'package:bookingyard/features/home/presentation/screens/home_screen.dart';
import 'package:bookingyard/features/expenses/presentation/screens/expenses_screen.dart';
import 'package:bookingyard/features/explore/presentation/screens/explore_screen.dart';
import 'package:bookingyard/features/profile/presentation/screens/profile_screen.dart';
import 'package:bookingyard/features/profile/presentation/screens/guest_profile_screen.dart';
import 'package:bookingyard/features/auth/presentation/providers/auth_state_provider.dart';
import 'bottom_nav_provider.dart';

class MainScaffold extends ConsumerWidget {
  const MainScaffold({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(bottomNavIndexProvider);

    // 🔑 AUTH STATE
    final authAsync = ref.watch(authStateProvider);
    final user = authAsync.value;

    return Scaffold(
      body: IndexedStack(
        index: index,
        children: [
          const HomeScreen(),
          const ExploreScreen(), // Explore
          const ExpensesScreen(),
          const ExpensesScreen(), // Expenses

          // ✅ PROFILE TAB DECISION (THIS IS THE REAL USE)
          user != null
              ? const ProfileScreen()
              : const GuestProfileScreen(),
        ],
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: index,
        onTap: (newIndex) {
          ref.read(bottomNavIndexProvider.notifier).state = newIndex;
        },
      ),
    );
  }
}
