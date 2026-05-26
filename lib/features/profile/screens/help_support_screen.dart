import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../providers/help_support_provider.dart';

class HelpSupportScreen extends ConsumerStatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  ConsumerState<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends ConsumerState<HelpSupportScreen> {

  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final msgCtrl = TextEditingController();
  int messageLength = 0;

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;

    final card = isLight
        ? const Color(0xFFF3F4F6)
        : AppColors.darkCard;

    final faqAsync = ref.watch(faqProvider);

    return Scaffold(

      body: ListView(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          MediaQuery.of(context).padding.bottom + 30,
        ),
        children: [

          _header(context),

          const SizedBox(height: 25),

          _contactCards(theme, card),

          const SizedBox(height: 30),

          _faqSection(theme, faqAsync, card),

          const SizedBox(height: 30),

          _messageSection(theme, card),
        ],
      ),
    );
  }

  Widget _header(BuildContext context) {

    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.fromLTRB(0, 30, 16, 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: theme.brightness == Brightness.dark
                ? Colors.white.withValues(alpha: .08)
                : Colors.black.withValues(alpha: .08),
          ),
        ),
      ),
      child: Row(
        children: [

          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),

          const SizedBox(width: 6),

          Text(
            "Help & Support",
            style: theme.textTheme.titleMedium,
          ),
        ],
      ),
    );
  }

  Widget _contactCards(ThemeData theme, Color card) {

    return Row(
      children: [

        Expanded(child: _contactItem(theme, card,
            Icons.call_outlined, "Call Us", "9AM – 9PM")),

        const SizedBox(width: 12),

        Expanded(child: _contactItem(theme, card,
            Icons.mail_outline, "Email", "24hr reply")),

        const SizedBox(width: 12),

        Expanded(child: _contactItem(theme, card,
            Icons.chat_bubble_outline, "Live Chat", "Online now")),
      ],
    );
  }

  Widget _contactItem(
      ThemeData theme,
      Color card,
      IconData icon,
      String title,
      String subtitle) {

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: theme.colorScheme.primary.withValues(alpha: .15),
        ),
      ),
      child: Column(
        children: [

          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: .15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: theme.colorScheme.primary),
          ),

          const SizedBox(height: 10),

          Text(title, style: theme.textTheme.bodyMedium),

          const SizedBox(height: 4),

          Text(subtitle, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }

  Widget _faqSection(
      ThemeData theme,
      AsyncValue<List<Map<String, String>>> faqAsync,
      Color card) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Row(
          children: [
            Icon(Icons.help_outline,
                color: theme.colorScheme.primary),
            const SizedBox(width: 6),
            Text("Frequently Asked Questions",
                style: theme.textTheme.titleMedium),
          ],
        ),

        const SizedBox(height: 16),

        faqAsync.when(

          data: (faqs) {

            return Column(
              children: faqs.map((f) {

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: card,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Theme(
                    data: Theme.of(context).copyWith(
                      dividerColor: Colors.transparent, // removes white line
                    ),
                    child: ExpansionTile(
                      tilePadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                      iconColor: Theme.of(context).colorScheme.primary,
                      collapsedIconColor: Theme.of(context).colorScheme.primary,

                      title: Text(
                        f["q"]!,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      children: [
                        Text(
                          f["a"]!,
                          style: Theme.of(context).textTheme.bodySmall,
                        )
                      ],
                    ),
                  )
                );

              }).toList(),
            );
          },

          loading: () =>
          const Center(child: CircularProgressIndicator()),

          error: (e, s) =>
          const Text("Failed to load FAQs"),
        ),
      ],
    );
  }

  Widget _messageSection(ThemeData theme, Color card) {

    final isLight = theme.brightness == Brightness.light;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Row(
          children: [
            Icon(Icons.send, color: theme.colorScheme.primary),
            const SizedBox(width: 6),
            Text("Send us a message",
                style: theme.textTheme.titleMedium),
          ],
        ),

        const SizedBox(height: 16),

        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isLight ? Colors.white : const Color(0xFF020617),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: isLight
                  ? Colors.black.withValues(alpha: .05)
                  : Colors.white.withValues(alpha: .05),
            ),
          ),
          child: Column(
            children: [

              _input(theme, nameCtrl, "Your name"),

              const SizedBox(height: 12),

              _input(theme, emailCtrl, "Email address"),

              const SizedBox(height: 12),

              _messageInput(theme),

              const SizedBox(height: 18),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {

                    ref.read(helpSupportControllerProvider.notifier)
                        .sendMessage(
                      name: nameCtrl.text,
                      email: emailCtrl.text,
                      message: msgCtrl.text,
                    );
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
                          Color(0xFF4DA3FF),
                          Color(0xFF1E88FF),
                        ],
                      ),
                      borderRadius: BorderRadius.all(
                        Radius.circular(14),
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        "Send Message",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                          color: Colors.black,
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
    );
  }

  Widget _input(
      ThemeData theme,
      TextEditingController ctrl,
      String hint,
      ) {

    final isLight = theme.brightness == Brightness.light;

    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: isLight ? const Color(0xFFF3F4F6) : const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(14),
      ),
      child: TextField(
        controller: ctrl,
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          hintStyle: TextStyle(
            color: theme.textTheme.bodySmall?.color,
          ),
        ),
      ),
    );
  }

  Widget _messageInput(ThemeData theme) {

    final isLight = theme.brightness == Brightness.light;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [

        Container(
          height: 120,
          decoration: BoxDecoration(
            color: isLight
                ? const Color(0xFFF3F4F6)
                : const Color(0xFF0F172A),
            borderRadius: BorderRadius.circular(14),
          ),
          child: TextField(
            controller: msgCtrl,
            maxLength: 1000,
            maxLines: null,
            onChanged: (value) {
              setState(() {
                messageLength = value.length;
              });
            },
            decoration: InputDecoration(
              hintText: "How can we help?",
              border: InputBorder.none,
              counterText: "",
              contentPadding: const EdgeInsets.all(16),
              hintStyle: TextStyle(
                color: theme.textTheme.bodySmall?.color,
              ),
            ),
          ),
        ),

        const SizedBox(height: 4),

        Text(
          "$messageLength/1000",
          style: theme.textTheme.bodySmall,
        )
      ],
    );
  }

  Widget _field(
      ThemeData theme,
      TextEditingController ctrl,
      String hint,
      {int max = 1}) {

    return TextField(
      controller: ctrl,
      maxLines: max,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: theme.brightness == Brightness.dark
            ? const Color(0xFF020617)
            : Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}