import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bookingyard/features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:bookingyard/core/widgets/app_header.dart';
import 'package:bookingyard/core/theme/app_colors.dart';
import 'package:bookingyard/features/auth/presentation/providers/auth_service_provider.dart';
import 'package:bookingyard/features/profile/presentation/screens/my_bookings_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:bookingyard/features/profile/saved_addresses/screens/saved_addresses_screen.dart';
import 'package:bookingyard/features/profile/privacy_security/presentation/privacy_security_screen.dart';
import 'package:bookingyard/features/profile/help_support/help_support_screen.dart';
import 'package:bookingyard/features/profile/app_settings/presentation/app_settings_screen.dart';





class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    final cardColor = isLight ? const Color(0xFFF3F4F6) : AppColors.darkCard;
    final user = FirebaseAuth.instance.currentUser;
    final primaryText = Theme.of(context).textTheme.bodyMedium?.color;
    final secondaryText = Theme.of(context).textTheme.bodySmall?.color;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            /* ================= SAME HEADER AS HOME ================= */
            const AppHeader(),

            /* ================= PROFILE BODY ================= */
            SliverPadding(
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              sliver: SliverList(
                delegate: SliverChildListDelegate(
                  [
                    /* ================= PROFILE HEADER ================= */

                    Row(
                      children: [
                        CircleAvatar(
                          radius: 35,
                          backgroundColor:
                          AppColors.primaryBlue.withValues(alpha: 0.15),
                          backgroundImage: user?.photoURL != null
                              ? NetworkImage(user!.photoURL!)
                              : null,
                          child: user?.photoURL == null
                              ? const Icon(
                            Icons.person,
                            size: 32,
                            color: AppColors.primaryBlue,
                          )
                              : null,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    user?.displayName ?? 'Guest User',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: const BoxDecoration(
                                      color: Colors.green,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.star,
                                      size: 12,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                user?.email ?? 'No email available',
                                style: TextStyle(
                                  color: secondaryText,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 4),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color:
                                  Colors.amber.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Text(
                                  '⭐ Premium Member',
                                  style: TextStyle(
                                    color: Colors.amber,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    /* ================= STATS ================= */

                    Row(
                      children: [
                        _statCard('0', 'Bookings', cardColor, primaryText),
                        _statCard('₹0', 'Spent', cardColor, primaryText),
                        _statCard('--', 'Rating', cardColor, primaryText),
                      ],
                    ),

                    const SizedBox(height: 20),

                    /* ================= OPTIONS ================= */

                    _optionTile(
                      context,
                      icon: Icons.person_outline,
                      title: 'Edit Profile',
                      subtitle: 'Update your personal info',
                      cardColor: cardColor,
                      primaryText: primaryText,
                      secondaryText: secondaryText,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const EditProfileScreen(),
                          ),
                        );
                      },
                    ),
                    _optionTile(
                      context,
                      icon: Icons.location_on_outlined,
                      title: 'Saved Addresses',
                      subtitle: 'Manage delivery addresses',
                      cardColor: cardColor,
                      primaryText: primaryText,
                      secondaryText: secondaryText,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SavedAddressesScreen(),
                          ),
                        );
                      },
                    ),
                    _optionTile(
                      context,
                      icon: Icons.calendar_today,
                      title: 'My Bookings',
                      subtitle: 'Bookings status',
                      cardColor: cardColor,
                      primaryText: primaryText,
                      secondaryText: secondaryText,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const MyBookingsScreen(),
                          ),
                        );
                      },
                    ),
                    _optionTile(
                      context,
                      icon: Icons.favorite_border,
                      title: 'Favorites',
                      subtitle: 'Your liked services',
                      cardColor: cardColor,
                      primaryText: primaryText,
                      secondaryText: secondaryText,
                    ),
                    _optionTile(
                      context,
                      icon: Icons.notifications_none,
                      title: 'Notifications',
                      subtitle: 'Manage alerts',
                      cardColor: cardColor,
                      primaryText: primaryText,
                      secondaryText: secondaryText,
                    ),
                    _optionTile(
                      context,
                      icon: Icons.lock_outline,
                      title: 'Privacy & Security',
                      subtitle: 'Account security settings',
                      cardColor: cardColor,
                      primaryText: primaryText,
                      secondaryText: secondaryText,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PrivacySecurityScreen(),
                          ),
                        );
                      },
                    ),
                    _optionTile(
                      context,
                      icon: Icons.help_outline,
                      title: 'Help & Support',
                      subtitle: 'FAQs and contact us',
                      cardColor: cardColor,
                      primaryText: primaryText,
                      secondaryText: secondaryText,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const HelpSupportScreen(),
                          ),
                        );
                      },
                    ),
                    _optionTile(
                      context,
                      icon: Icons.settings_outlined,
                      title: 'App Settings',
                      subtitle: 'Language, theme & more',
                      cardColor: cardColor,
                      primaryText: primaryText,
                      secondaryText: secondaryText,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AppSettingsScreen(),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 24),

                    /* ================= LOGOUT ================= */

                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.red),
                        foregroundColor: Colors.red,
                        minimumSize: const Size(double.infinity, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () async {
                        final shouldLogout = await showDialog<bool>(
                          context: context,
                          barrierDismissible: false,
                          builder: (context) {
                            return AlertDialog(
                              backgroundColor: isLight
                                  ? Colors.white
                                  : AppColors.darkCard,
                              surfaceTintColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              title: const Text('Confirm Logout'),
                              content: const Text(
                                'Are you sure you want to log out of BookingYard?',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context, false);
                                  },
                                  child: const Text('Cancel'),
                                ),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.red,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.pop(context, true);
                                  },
                                  child: const Text(
                                    'Logout',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ],
                            );
                          },
                        );

                        if (shouldLogout == true) {
                          final auth = ref.read(authServiceProvider);

                          try {
                            await auth.signOut();

                            if (!context.mounted) return;

                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              '/',
                                  (route) => false,
                            );
                          } catch (e) {
                            if (!context.mounted) return;

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Logout failed. Please try again.'),
                              ),
                            );
                          }
                        }
                      },
                      icon: const Icon(Icons.logout),
                      label: const Text('Log Out'),
                    ),

                    const SizedBox(height: 16),

                    Center(
                      child: Text(
                        'BookingYard v1.0.0',
                        style:
                        Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 12,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /* ================= HELPERS ================= */

  Widget _statCard(
      String value,
      String label,
      Color cardColor,
      Color? textColor,
      ) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _optionTile(
      BuildContext context, {
        VoidCallback? onTap,
        required IconData icon,
        required String title,
        required String subtitle,
        required Color cardColor,
        required Color? primaryText,
        required Color? secondaryText,
      }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primaryBlue.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.primaryBlue),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: primaryText,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            color: secondaryText,
            fontSize: 12,
          ),
        ),
        trailing: const Icon(Icons.chevron_right),

        // ✅ MERGED & FIXED
        onTap: onTap,
      ),

    );
  }
}
