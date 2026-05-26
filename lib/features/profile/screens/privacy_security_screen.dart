import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/security_provider.dart';
import '../../../../core/widgets/top_banner.dart';

class PrivacySecurityScreen extends ConsumerStatefulWidget {
  const PrivacySecurityScreen({super.key});

  @override
  ConsumerState<PrivacySecurityScreen> createState() =>
      _PrivacySecurityScreenState();
}

class _PrivacySecurityScreenState
    extends ConsumerState<PrivacySecurityScreen> {

  final currentCtrl = TextEditingController();
  final newCtrl = TextEditingController();
  final confirmCtrl = TextEditingController();

  bool hide1 = true;
  bool hide2 = true;
  bool hide3 = true;
  bool passwordMismatch = false;

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;

    final card = isLight
        ? const Color(0xFFF7F8FA)
        : AppColors.darkCard;

    return Scaffold(

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          Container(
            padding: const EdgeInsets.fromLTRB(0, 30, 16, 16),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white.withValues(alpha: 0.08)
                      : Colors.black.withValues(alpha: 0.08),
                ),
              ),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),

                const SizedBox(width: 4),

                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .primary
                        .withValues(alpha: .15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.security,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),

                const SizedBox(width: 12),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Privacy & Security",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "Manage your account security",
                      style: Theme.of(context).textTheme.bodySmall,
                    )
                  ],
                )
              ],
            ),
          ),

          const SizedBox(height: 25),

          // --- Heading with Key Icon ---
          Row(
            children: [
              Icon(
                Icons.vpn_key_outlined, // 🔑 Blue key icon as seen in reference
                color: const Color(0xFF3B82F6),
                size: 22,
              ),
              const SizedBox(width: 8),
              Text(
                "Change Password",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: isLight
                      ? theme.textTheme.bodyMedium?.color
                      : Colors.white,
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),


          Container(
            padding: const EdgeInsets.all(20), // Slightly more breathing room
            decoration: BoxDecoration(
              color: isLight
                  ? const Color(0xFFECEFF3)
                  : const Color(0xFF0F172A), // Deep navy background from image
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withValues(alpha: 0.05)), // Subtle border
            ),
            child: Column(
              children: [
                _passwordField(
                  controller: currentCtrl,
                  hint: "Current password",
                  hide: hide1,
                  toggle: () => setState(() => hide1 = !hide1),
                ),
                const SizedBox(height: 12),
                _passwordField(
                  controller: newCtrl,
                  hint: "New password",
                  hide: hide2,
                  toggle: () => setState(() => hide2 = !hide2),
                ),
                const SizedBox(height: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _passwordField(
                      controller: confirmCtrl,
                      hint: "Confirm new password",
                      hide: hide3,
                      toggle: () => setState(() => hide3 = !hide3),
                      showError: passwordMismatch,
                    ),

                    if (passwordMismatch)
                      const Padding(
                        padding: EdgeInsets.only(top: 6, left: 6),
                        child: Text(
                          "Password do not match",
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 12,
                          ),
                        ),
                      )
                  ],
                ),
                const SizedBox(height: 20),

                // --- Responsive Vibrant Blue Button ---
                SizedBox(
                  width: double.infinity,
                  height: 52, // Fixed height for a premium feel
                  child: ElevatedButton(
                    onPressed: () async {

                      if (newCtrl.text != confirmCtrl.text) {

                        setState(() {
                          passwordMismatch = true;
                        });

                        return;
                      }

                      setState(() {
                        passwordMismatch = false;
                      });

                      await ref.read(securityProvider.notifier).changePassword(
                        current: currentCtrl.text,
                        newPass: newCtrl.text,
                      );


                      if (!mounted) return;

                      TopBanner.show(
                        context,
                        message: "Password updated successfully",
                        backgroundColor: Colors.green,
                        icon: Icons.check_circle,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3B82F6), // Vibrant blue from image
                      foregroundColor: const Color(0xFF0F172A), // Dark text on blue button
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      "Update Password",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                  ),
                )
              ],
            ),
          ),

          const SizedBox(height: 25),

          Divider(
            thickness: 1,
            color: isLight
                ? Colors.black.withValues(alpha: 0.08)
                : Colors.white.withValues(alpha: 0.08),
          ),

          const SizedBox(height: 25),

          Row(
            children: const [
              Icon(
                Icons.delete_outline,
                color: Colors.red,
                size: 22,
              ),
              SizedBox(width: 8),
              Text(
                "Delete Account",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Theme.of(context).brightness == Brightness.light
                  ? const Color(0xFFFFFFFF)
                  : const Color(0xFF020617),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: Colors.red.withValues(alpha: 0.35),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  "Permanently delete your account and all associated data. This action cannot be undone.",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 13.5,
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 18),

                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      _confirmDelete(context);
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Ink(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFFEF4444),
                            Color(0xFFDC2626),
                          ],
                        ),
                        borderRadius: BorderRadius.all(
                          Radius.circular(14),
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          "Delete My Account",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                )

              ],
            ),
          )

        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context) {

    showDialog(
      context: context,
      builder: (context) {

        return AlertDialog(

          title: const Text("Are you absolutely sure?"),

          content: const Text(
              "This will permanently delete your account, bookings, favorites, and all associated data."),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () {

                ref.read(securityProvider.notifier)
                    .deleteAccount();

                Navigator.pop(context);

              },
              child: const Text("Delete Account"),
            )

          ],
        );
      },
    );
  }

  Widget _passwordField({
    required TextEditingController controller,
    required String hint,
    required bool hide,
    required VoidCallback toggle,
    bool showError = false,
  }) {

    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.light
            ? const Color(0xFFFFFFFF)
            : const Color(0xFF020617),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: showError
              ? Colors.red
              : Colors.white.withValues(alpha: 0.08),
        ),
      ),
      child: TextField(
        controller: controller,
        obscureText: hide,
        style: TextStyle(
          color: Theme.of(context).brightness == Brightness.light
              ? Colors.black87
              : Colors.white,
          fontSize: 14,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: Theme.of(context).brightness == Brightness.light
                ? Colors.grey.shade600
                : Colors.grey,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          suffixIcon: IconButton(
            icon: Icon(
              hide
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              color: Colors.grey,
              size: 20,
            ),
            onPressed: toggle,
          ),
        ),
      ),
    );
  }
}