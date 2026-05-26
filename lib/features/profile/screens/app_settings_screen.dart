import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/settings_provider.dart';
import '../../../../shared/providers/theme_provider.dart';

class AppSettingsScreen extends ConsumerWidget {
  const AppSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;

    final settings = ref.watch(settingsProvider);

    final card = isLight ? Colors.white : const Color(0xFF020617);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            16,
            16,
            16,
            MediaQuery.of(context).padding.bottom + 20,
          ),
          children: [

            // ================= HEADER =================
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                ),

                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: .15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.settings,
                      color: theme.colorScheme.primary),
                ),

                const SizedBox(width: 10),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Settings",
                        style: theme.textTheme.titleMedium),
                    Text("Manage your preferences",
                        style: theme.textTheme.bodySmall),
                  ],
                )
              ],
            ),

            const SizedBox(height: 20),

            Divider(
              color: isLight
                  ? Colors.black.withValues(alpha: .1)
                  : Colors.white.withValues(alpha: .1),
            ),

            const SizedBox(height: 20),

            // ================= APPEARANCE =================
            _sectionTitle(theme, Icons.wb_sunny_outlined, "Appearance"),

            const SizedBox(height: 14),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: _card(theme, card),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    "Choose how the app looks to you",
                    style: theme.textTheme.bodySmall,
                  ),

                  const SizedBox(height: 14),

                  Row(
                    children: [

                      _themeBtn(
                        context,
                        "Light",
                        Icons.wb_sunny,
                        ThemeMode.light,
                        ref,
                      ),

                      const SizedBox(width: 10),

                      _themeBtn(
                        context,
                        "Dark",
                        Icons.dark_mode,
                        ThemeMode.dark,
                        ref,
                      ),

                      const SizedBox(width: 10),

                      _themeBtn(
                        context,
                        "System",
                        Icons.desktop_windows,
                        ThemeMode.system,
                        ref,
                      ),
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ================= LANGUAGE =================
            _sectionTitle(theme, Icons.language, "Language"),

            const SizedBox(height: 14),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: _card(theme, card),
              child: _languageSelector(
                context,
                theme,
                settings.language,
                    (v) {
                  ref.read(settingsProvider.notifier).setLanguage(v);
                },
              ),
            ),

            const SizedBox(height: 24),

            Divider(
              color: isLight
                  ? Colors.black.withValues(alpha: .1)
                  : Colors.white.withValues(alpha: .1),
            ),

            const SizedBox(height: 24),

            // ================= NOTIFICATIONS =================
            _sectionTitle(theme, Icons.notifications_none, "Notifications"),

            const SizedBox(height: 14),

            Container(
              decoration: _card(theme, card),
              child: Column(
                children: [

                  _switchTile(
                    context,
                    "Push Notifications",
                    "Bookings and updates",
                    settings.push,
                        (v) => ref.read(settingsProvider.notifier).togglePush(v),
                  ),

                  _divider(context),

                  _switchTile(
                    context,
                    "Email Notifications",
                    "Booking confirmations",
                    settings.email,
                        (v) => ref.read(settingsProvider.notifier).toggleEmail(v),
                  ),

                  _divider(context),

                  _switchTile(
                    context,
                    "SMS Notifications",
                    "Important updates",
                    settings.sms,
                        (v) => ref.read(settingsProvider.notifier).toggleSms(v),
                  ),

                  _divider(context),

                  _switchTile(
                    context,
                    "Promotional Offers",
                    "Discounts and special offers",
                    settings.promo,
                        (v) => ref.read(settingsProvider.notifier).togglePromo(v),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // ================= UI HELPERS =================

  Widget _sectionTitle(ThemeData theme, IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: theme.colorScheme.primary),
        const SizedBox(width: 8),
        Text(text, style: theme.textTheme.titleMedium),
      ],
    );
  }

  BoxDecoration _card(ThemeData theme, Color color) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(
        color: theme.brightness == Brightness.dark
            ? Colors.white.withValues(alpha: .05)
            : Colors.black.withValues(alpha: .05),
      ),
    );
  }

  Widget _divider(BuildContext context) {
    return Divider(
      height: 1,
      color: Theme.of(context).brightness == Brightness.dark
          ? Colors.white.withValues(alpha: .05)
          : Colors.black.withValues(alpha: .05),
    );
  }

  Widget _switchTile(
      BuildContext context,
      String title,
      String sub,
      bool value,
      Function(bool) onChanged,
      ) {
    return ListTile(
      title: Text(title),
      subtitle: Text(
        sub,
        style: TextStyle(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.grey.shade400   // 👈 premium dark mode grey
              : Colors.grey.shade600,  // 👈 light mode ke liye balanced grey
          fontSize: 13,
        ),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
      ),
    );
  }

  Widget _themeBtn(
      BuildContext context,
      String label,
      IconData icon,
      ThemeMode mode,
      WidgetRef ref,
      ) {

    final current = ref.watch(themeModeProvider);

    final selected = current == mode;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          ref.read(themeModeProvider.notifier).setThemeMode(mode);
        },
        child: Container(
          height: 90,
          decoration: BoxDecoration(
            color: selected
                ? Theme.of(context).colorScheme.primary.withValues(alpha: .15)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected
                  ? Theme.of(context).colorScheme.primary
                  : Colors.transparent,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon,
                  color: selected
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).iconTheme.color),
              const SizedBox(height: 6),
              Text(label),
            ],
          ),
        ),
      ),
    );
  }

  Widget _languageSelector(
      BuildContext context,
      ThemeData theme,
      String selected,
      Function(String) onSelect,
      ) {

    final isLight = theme.brightness == Brightness.light;

    final bg = isLight ? Colors.white : const Color(0xFF020617);

    final items = [
      ("English", "English"),
      ("Hindi", "हिंदी"),
      ("Marathi", "मराठी"),
      ("Gujarati", "ગુજરાતી"),
      ("Tamil", "தமிழ்"),
    ];

    return GestureDetector(
      onTap: () async {

        final value = await showMenu<String>(
          context: context,
          position: const RelativeRect.fromLTRB(20, 260, 16, 0),

          elevation: 0,
          color: bg,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(
              color: isLight
                  ? Colors.black.withValues(alpha: .06)
                  : Colors.white.withValues(alpha: .08), // 👈 premium border
              width: 1.5,
            ),
          ),

          items: items.map((e) {

            final label = "${e.$1} (${e.$2})";
            final isSelected = selected == label;

            return PopupMenuItem<String>(
              value: label,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),

              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFFFBBF24) // yellow
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),

                child: Row(
                  children: [

                    // ✔ icon
                    if (isSelected)
                      const Icon(Icons.check, size: 18, color: Colors.black)
                    else
                      const SizedBox(width: 18),

                    const SizedBox(width: 10),

                    // TEXT DESIGN
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "${e.$1} ",
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.black
                                  : (isLight ? Colors.black : Colors.white),
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                          TextSpan(
                            text: "(${e.$2})",
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.black.withValues(alpha: .7)
                                  : (isLight ? Colors.grey.shade700 : Colors.grey),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        );

        if (value != null) {
          onSelect(value);
        }
      },

      child: Container(
        height: 52,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isLight
                ? Colors.black.withValues(alpha: .08)
                : Colors.white.withValues(alpha: .08),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(selected, style: theme.textTheme.bodyMedium),
            Icon(Icons.keyboard_arrow_down,
                color: theme.iconTheme.color),
          ],
        ),
      ),
    );
  }
}