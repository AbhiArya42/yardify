import 'package:flutter/material.dart';
import 'package:bookingyard/core/theme/app_colors.dart';

class AuthWidgets {
  static Widget inputField(
      BuildContext context, {
        required IconData icon,
        required String hint,
        IconData? suffix,
      }) {
    final isLight = Theme.of(context).brightness == Brightness.light;

    return TextField(
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        suffixIcon: suffix != null ? Icon(suffix) : null,
        hintText: hint,
        filled: true,
        fillColor:
        isLight ? const Color(0xFFF3F4F6) : AppColors.darkCard,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  static Widget primaryButton(
      BuildContext context,
      String text,
      VoidCallback onPressed,
      ) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBlue,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  static Widget divider(BuildContext context) {
    final color = Theme.of(context).dividerColor;
    return Row(
      children: [
        Expanded(child: Divider(color: color)),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Text('OR CONTINUE WITH'),
        ),
        Expanded(child: Divider(color: color)),
      ],
    );
  }

  static Widget googleButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton.icon(
        icon: const Text(
          'G',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        label: const Text('Continue with Google'),
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }
}
