import 'package:flutter/material.dart';
import 'package:bookingyard/core/theme/app_colors.dart';
import 'package:flutter/gestures.dart';
import 'sign_in_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bookingyard/features/auth/presentation/providers/auth_service_provider.dart';
import 'package:bookingyard/shared/main_scaffold.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  final _firstNameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmPasswordCtrl = TextEditingController();

  String? _firstNameError;
  String? _emailError;
  String? _passwordError;
  String? _confirmPasswordError;

  Future<void> _validateAndSubmit() async {
    setState(() {
      _firstNameError = null;
      _emailError = null;
      _passwordError = null;
      _confirmPasswordError = null;

      if (_firstNameCtrl.text.trim().isEmpty) {
        _firstNameError = 'Your name is required';
      }
      if (!_emailCtrl.text.contains('@')) {
        _emailError = 'Enter a valid email address';
      }
      if (_passwordCtrl.text.isEmpty) {
        _passwordError = 'Password is required';
      } else if (_passwordCtrl.text.length < 6) {
        _passwordError = 'Minimum 6 characters';
      }
      if (_confirmPasswordCtrl.text.isEmpty) {
        _confirmPasswordError = 'Confirm password';
      } else if (_passwordCtrl.text != _confirmPasswordCtrl.text) {
        _confirmPasswordError = 'Passwords do not match';
      }
    });

    if (_firstNameError == null &&
        _emailError == null &&
        _passwordError == null &&
        _confirmPasswordError == null) {

      final navigator = Navigator.of(context);
      final messenger = ScaffoldMessenger.of(context);

      try {
        final auth = ref.read(authServiceProvider);

        await auth.signUpWithEmail(
          email: _emailCtrl.text.trim(),
          password: _passwordCtrl.text.trim(),
        );

        if (!mounted) return;

        navigator.pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (_) => const MainScaffold(),
          ),
              (route) => false,
        );
      } catch (e) {
        if (!mounted) return;

        messenger.showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    final secondaryText = Theme.of(context).textTheme.bodySmall?.color;

    final headerBorder = isLight
        ? Colors.black.withValues(alpha: 0.08)
        : Colors.white.withValues(alpha: 0.12);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // ================= HEADER =================
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: headerBorder)),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Create Account',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),

            // ================= BODY =================
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 15),

                    // LOGO
                    Center(
                      child: Container(
                        height: 68,
                        width: 68,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF4DA3FF), Color(0xFF1E88FF)],
                          ),
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          'BY',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    Center(
                      child: Column(
                        children: [
                          Text(
                            'BookingYard',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text('Join us today',
                              style: TextStyle(color: secondaryText)),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // ================= ENTER YOUR NAME =================
                    _inputField(
                      context,
                      label: 'Your Name',
                      controller: _firstNameCtrl,
                      textCapitalization: TextCapitalization.words,
                      icon: Icons.person_outline,
                      hint: 'Enter your name',
                      errorText: _firstNameError,
                    ),

                    const SizedBox(height: 16),

                    // ================= EMAIL / PHONE =================
                    _inputField(
                      context,
                      label: 'Email',
                      controller: _emailCtrl,
                      icon: Icons.email_outlined,
                      hint: 'Enter your email id',
                      errorText: _emailError,
                    ),

                    const SizedBox(height: 16),

                    // ================= CREATE PASSWORD =================
                    _passwordField(
                      context,
                      label: 'Create Password',
                      controller: _passwordCtrl,
                      obscure: _obscurePassword,
                      errorText: _passwordError,
                      onToggle: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),

                    const SizedBox(height: 16),

                    // ================= CONFIRM PASSWORD =================
                    _passwordField(
                      context,
                      label: 'Confirm Password',
                      controller: _confirmPasswordCtrl,
                      obscure: _obscureConfirmPassword,
                      errorText: _confirmPasswordError,
                      onToggle: () {
                        setState(() {
                          _obscureConfirmPassword =
                          !_obscureConfirmPassword;
                        });
                      },
                    ),

                    const SizedBox(height: 22),

                    // ================= CREATE ACCOUNT BUTTON =================
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryBlue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: _validateAndSubmit,
                        child: const Text(
                          'Create Account',
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.white),
                        ),
                      ),
                    ),

                    const SizedBox(height: 26),

                    // ================= DIVIDER =================
                    Row(
                      children: [
                        Expanded(child: Divider(color: secondaryText)),
                        Padding(
                          padding:
                          const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            'OR CONTINUE WITH',
                            style: TextStyle(
                              fontSize: 11,
                              letterSpacing: 0.6,
                              color: secondaryText,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Expanded(child: Divider(color: secondaryText)),
                      ],
                    ),

                    const SizedBox(height: 22),

                    // ================= CONTINUE WITH GOOGLE =================
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(
                            color: isLight
                                ? Colors.black.withValues(alpha: 0.15)
                                : Colors.white.withValues(alpha: 0.18),
                          ),
                          backgroundColor:
                          isLight ? Colors.white : Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () async {
                          final navigator = Navigator.of(context);
                          final messenger = ScaffoldMessenger.of(context);

                          try {
                            final auth = ref.read(authServiceProvider);

                            await auth.signInWithGoogle();

                            if (!mounted) return;

                            navigator.pushAndRemoveUntil(
                              MaterialPageRoute(
                                builder: (_) => const MainScaffold(),
                              ),
                                  (route) => false,
                            );
                          } catch (e) {
                            if (!mounted) return;

                            messenger.showSnackBar(
                              SnackBar(content: Text(e.toString())),
                            );
                          }
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/icons/google.png',
                              height: 32,
                              width: 32,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Continue with Google',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: isLight
                                    ? Colors.black87
                                    : Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 26),

                    // ================= SIGN IN LINK =================
                    Center(
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Already have an account? ',
                              style: TextStyle(color: secondaryText),
                            ),
                            TextSpan(
                              text: 'Sign in',
                              style: const TextStyle(
                                color: AppColors.primaryBlue,
                                fontWeight: FontWeight.w600,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                      const SignInScreen(),
                                    ),
                                  );
                                },
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= INPUT FIELD =================
  Widget _inputField(
      BuildContext context, {
        required String label,
        required TextEditingController controller,
        required IconData icon,
        required String hint,
        String? errorText,
        TextCapitalization textCapitalization = TextCapitalization.none,
      }) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    final secondaryText = Theme.of(context).textTheme.bodySmall?.color;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          textCapitalization: textCapitalization,
          decoration: InputDecoration(
            prefixIcon: Icon(icon),
            hintText: hint,
            hintStyle:
            TextStyle(color: secondaryText?.withValues(alpha: 0.6)),
            filled: true,
            fillColor:
            isLight ? const Color(0xFFF3F4F6) : AppColors.darkCard,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: errorText != null
                    ? Colors.red
                    : isLight
                    ? Colors.black.withValues(alpha: 0.12)
                    : Colors.white.withValues(alpha: 0.18),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color:
                errorText != null ? Colors.red : AppColors.primaryBlue,
                width: 1.4,
              ),
            ),
          ),
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 6, left: 12),
            child: Text(
              errorText,
              style: const TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
    );
  }

  // ================= PASSWORD FIELD =================
  Widget _passwordField(
      BuildContext context, {
        required String label,
        required TextEditingController controller,
        required bool obscure,
        required VoidCallback onToggle,
        String? errorText,
      }) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    final secondaryText = Theme.of(context).textTheme.bodySmall?.color;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          obscureText: obscure,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.lock_outline),
            suffixIcon: IconButton(
              icon: Icon(
                obscure
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
              onPressed: onToggle,
            ),
            hintText: label,
            hintStyle:
            TextStyle(color: secondaryText?.withValues(alpha: 0.6)),
            filled: true,
            fillColor:
            isLight ? const Color(0xFFF3F4F6) : AppColors.darkCard,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: errorText != null
                    ? Colors.red
                    : isLight
                    ? Colors.black.withValues(alpha: 0.12)
                    : Colors.white.withValues(alpha: 0.18),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color:
                errorText != null ? Colors.red : AppColors.primaryBlue,
                width: 1.4,
              ),
            ),
          ),
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 6, left: 12),
            child: Text(
              errorText,
              style: const TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
    );
  }
}
