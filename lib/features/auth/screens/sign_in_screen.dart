import 'package:flutter/material.dart';
import 'package:bookingyard/core/theme/app_colors.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'sign_up_screen.dart';
import '../providers/auth_service_provider.dart';
import 'package:bookingyard/shared/scaffolds/main_scaffold.dart'; // ✅ CORRECT PATH

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool _obscurePassword = true;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  String? _emailError;
  String? _passwordError;

  Future<void> _validateAndSubmit(WidgetRef ref) async {
    setState(() {
      _emailError = null;
      _passwordError = null;

      if (_emailController.text.trim().isEmpty) {
        _emailError = 'Email is required';
      } else if (!_emailController.text.contains('@')) {
        _emailError = 'Enter a valid email address';
      }

      if (_passwordController.text.isEmpty) {
        _passwordError = 'Password is required';
      } else if (_passwordController.text.length < 6) {
        _passwordError = 'Password must be at least 6 characters';
      }
    });

    if (_emailError != null || _passwordError != null) return;

    try {
      final auth = ref.read(authServiceProvider);

      await auth.signInWithEmail(
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );

      // ✅ REDIRECT AFTER SUCCESSFUL LOGIN
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const MainScaffold()),
            (route) => false,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    final secondaryText = Theme.of(context).textTheme.bodySmall?.color;

    final headerBorder = isLight
        ? Colors.black.withValues(alpha: 0.08)
        : Colors.white.withValues(alpha: 0.12);

    return Consumer(
      builder: (context, ref, _) {
        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          body: SafeArea(
            child: Column(
              children: [
                // ================= HEADER =================
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: headerBorder),
                    ),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Welcome Back',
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
                                colors: [
                                  Color(0xFF4DA3FF),
                                  Color(0xFF1E88FF),
                                ],
                              ),
                            ),
                            alignment: Alignment.center,
                            child: const Text(
                              'BY',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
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
                              Text(
                                'Sign in to continue',
                                style: TextStyle(color: secondaryText),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 25),

                        // ================= EMAIL / PHONE =================
                        const Text('Email'),
                        const SizedBox(height: 6),
                        _inputField(
                          controller: _emailController,
                          context: context,
                          icon: Icons.email_outlined,
                          hint: 'Enter your email id',
                          hintColor: secondaryText,
                          errorText: _emailError,
                        ),

                        const SizedBox(height: 10),

                        // ================= PASSWORD =================
                        const Text('Password'),
                        const SizedBox(height: 6),
                        _passwordField(context, secondaryText),

                        if (_passwordError != null)
                          Padding(
                            padding:
                            const EdgeInsets.only(top: 6, left: 12),
                            child: Text(
                              _passwordError!,
                              style: const TextStyle(
                                color: Colors.red,
                                fontSize: 12,
                              ),
                            ),
                          ),


                        const SizedBox(height: 6),

                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                            child: const Text(
                              'Forgot password?',
                              style: TextStyle(color: AppColors.primaryBlue),
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        // ================= SIGN IN BUTTON =================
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
                            onPressed: () => _validateAndSubmit(ref),
                            child: const Text(
                              'Sign In',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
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
                        Padding(
                          padding:
                          const EdgeInsets.symmetric(horizontal: 4),
                          child: SizedBox(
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
                                  borderRadius:
                                  BorderRadius.circular(14),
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
                                mainAxisAlignment:
                                MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    'assets/icons/google.png',
                                    height: 35,
                                    width: 35,
                                  ),
                                  const SizedBox(width: 6),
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
                        ),

                        const SizedBox(height: 26),

                        // ================= SIGN UP LINK =================
                        Center(
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "Don't have an account? ",
                                  style: TextStyle(color: secondaryText),
                                ),
                                TextSpan(
                                  text: 'Sign up',
                                  style: const TextStyle(
                                    color: AppColors.primaryBlue,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  recognizer:
                                  TapGestureRecognizer()
                                    ..onTap = () {
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                          const SignUpScreen(),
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
      },
    );
  }

  // ================= INPUT FIELD =================
  Widget _inputField({
    required BuildContext context,
    required IconData icon,
    required String hint,
    required TextEditingController controller,
    Color? hintColor,
    String? errorText,
  }) {
    final isLight = Theme.of(context).brightness == Brightness.light;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          decoration: InputDecoration(
            prefixIcon: Icon(icon),
            hintText: hint,
            hintStyle:
            TextStyle(color: hintColor?.withValues(alpha: 0.6)),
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
                color: errorText != null
                    ? Colors.red
                    : AppColors.primaryBlue,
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
              style:
              const TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
    );
  }

  // ================= PASSWORD FIELD =================
  Widget _passwordField(BuildContext context, Color? secondaryText) {
    final isLight = Theme.of(context).brightness == Brightness.light;

    return TextField(
      controller: _passwordController,
      obscureText: _obscurePassword,
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.lock_outline),
        suffixIcon: IconButton(
          icon: Icon(
            _obscurePassword
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
          ),
          onPressed: () {
            setState(() {
              _obscurePassword = !_obscurePassword;
            });
          },
        ),
        hintText: 'Enter your password',
        hintStyle:
        TextStyle(color: secondaryText?.withValues(alpha: 0.6)),
        filled: true,
        fillColor:
        isLight ? const Color(0xFFF3F4F6) : AppColors.darkCard,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: _passwordError != null
                ? Colors.red
                : isLight
                ? Colors.black.withValues(alpha: 0.12)
                : Colors.white.withValues(alpha: 0.18),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: _passwordError != null
                ? Colors.red
                : AppColors.primaryBlue,
            width: 1.4,
          ),
        ),
      ),
    );
  }
}
