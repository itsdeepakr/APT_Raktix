import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../../core/router/app_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneController = TextEditingController();
  bool _isValid = false;

  @override
  void initState() {
    super.initState();
    _phoneController.addListener(() {
      final text = _phoneController.text.replaceAll(RegExp(r'[^0-9]'), '');
      setState(() => _isValid = text.length == 10);
    });
  }

  @override
  void dispose() { _phoneController.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 60),

              // Logo
              Container(
                width: 60, height: 60,
                decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(16)),
                child: Center(child: Text('R', style: AppTypography.headlineLarge.copyWith(color: Colors.white, fontWeight: FontWeight.w800))),
              ).animate().fadeIn(duration: 500.ms).scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1)),

              const SizedBox(height: 32),

              Text('Welcome to Raktix', style: AppTypography.headlineLarge.copyWith(color: AppColors.textPrimaryDark))
                  .animate().fadeIn(duration: 400.ms, delay: 200.ms),
              const SizedBox(height: 6),
              Text('Book appointments with the best providers near you', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondaryDark))
                  .animate().fadeIn(duration: 400.ms, delay: 300.ms),

              const SizedBox(height: 48),

              // Phone input
              Text('Phone Number', style: AppTypography.labelMedium.copyWith(color: AppColors.textSecondaryDark))
                  .animate().fadeIn(duration: 400.ms, delay: 400.ms),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(color: AppColors.darkCard, borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.darkBorder, width: 0.5)),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                      decoration: BoxDecoration(border: Border(right: BorderSide(color: AppColors.darkBorder, width: 0.5))),
                      child: Text('🇮🇳 +91', style: AppTypography.labelLarge.copyWith(color: AppColors.textPrimaryDark)),
                    ),
                    Expanded(
                      child: TextField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        maxLength: 10,
                        style: AppTypography.bodyLarge.copyWith(color: AppColors.textPrimaryDark, letterSpacing: 1.5),
                        decoration: InputDecoration(
                          hintText: '98765 43210',
                          hintStyle: AppTypography.bodyLarge.copyWith(color: AppColors.textTertiaryDark),
                          border: InputBorder.none,
                          counterText: '',
                          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                        ),
                      ),
                    ),
                    if (_isValid) Padding(
                      padding: const EdgeInsets.only(right: 14),
                      child: const Icon(Icons.check_circle_rounded, color: AppColors.success, size: 20),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 400.ms, delay: 500.ms),

              const SizedBox(height: 24),

              GradientButton(
                text: 'Continue',
                icon: Icons.arrow_forward_rounded,
                onPressed: _isValid ? () {
                  context.push(Routes.otp, extra: '+91${_phoneController.text}');
                } : null,
              ).animate().fadeIn(duration: 400.ms, delay: 600.ms),

              const SizedBox(height: 32),

              // Divider
              Row(children: [
                const Expanded(child: Divider(color: AppColors.darkDivider)),
                Padding(padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text('or continue with', style: AppTypography.caption.copyWith(color: AppColors.textTertiaryDark))),
                const Expanded(child: Divider(color: AppColors.darkDivider)),
              ]).animate().fadeIn(duration: 400.ms, delay: 700.ms),

              const SizedBox(height: 20),

              // Social login
              Row(children: [
                Expanded(child: _SocialButton(icon: '🟢', label: 'Google', onTap: () => context.go(Routes.home))),
                const SizedBox(width: 12),
                Expanded(child: _SocialButton(icon: '🍏', label: 'Apple', onTap: () => context.go(Routes.home))),
              ]).animate().fadeIn(duration: 400.ms, delay: 800.ms),

              const SizedBox(height: 40),

              // Terms
              Center(
                child: Text.rich(
                  TextSpan(
                    text: 'By continuing, you agree to our ',
                    style: AppTypography.caption.copyWith(color: AppColors.textTertiaryDark),
                    children: [
                      TextSpan(text: 'Terms of Service', style: TextStyle(color: AppColors.primary)),
                      const TextSpan(text: ' and '),
                      TextSpan(text: 'Privacy Policy', style: TextStyle(color: AppColors.primary)),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ).animate().fadeIn(duration: 400.ms, delay: 900.ms),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final String icon; final String label; final VoidCallback onTap;
  const _SocialButton({required this.icon, required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(color: AppColors.darkCard, borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.darkBorder, width: 0.5)),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(icon, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 8),
          Text(label, style: AppTypography.labelMedium.copyWith(color: AppColors.textPrimaryDark)),
        ]),
      ),
    );
  }
}
