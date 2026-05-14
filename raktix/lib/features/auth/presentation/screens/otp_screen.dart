import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../../core/router/app_router.dart';
import '../../data/auth_repository.dart';

class OtpScreen extends ConsumerStatefulWidget {
  final String phoneNumber;
  const OtpScreen({super.key, required this.phoneNumber});

  @override
  ConsumerState<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends ConsumerState<OtpScreen> {
  final _otpController = TextEditingController();
  bool _isLoading = false;

  Future<void> _verifyOtp() async {
    if (_otpController.text.length != 6) return;
    setState(() => _isLoading = true);
    final success = await ref.read(authStateProvider.notifier).verifyOtp(_otpController.text);
    setState(() => _isLoading = false);
    if (success && mounted) context.go(Routes.home);
  }

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 52, height: 56,
      textStyle: AppTypography.headlineLarge.copyWith(color: AppColors.textPrimaryDark),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.darkBorder),
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => context.pop())),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Text('Verify OTP', style: AppTypography.displaySmall.copyWith(color: AppColors.textPrimaryDark))
                  .animate().fadeIn(duration: 500.ms),
              const SizedBox(height: 8),
              Text('Enter the 6-digit code sent to ${widget.phoneNumber}',
                  style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondaryDark))
                  .animate().fadeIn(duration: 500.ms, delay: 200.ms),
              const SizedBox(height: 40),
              Center(
                child: Pinput(
                  length: 6, controller: _otpController,
                  defaultPinTheme: defaultPinTheme,
                  focusedPinTheme: defaultPinTheme.copyWith(
                    decoration: defaultPinTheme.decoration!.copyWith(
                      border: Border.all(color: AppColors.primary, width: 2))),
                  onCompleted: (_) => _verifyOtp(),
                ),
              ).animate().fadeIn(duration: 500.ms, delay: 400.ms),
              const SizedBox(height: 32),
              GradientButton(text: 'Verify & Continue', isLoading: _isLoading,
                onPressed: _isLoading ? null : _verifyOtp)
                  .animate().fadeIn(duration: 500.ms, delay: 600.ms),
              const SizedBox(height: 24),
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: Text('Resend OTP', style: AppTypography.labelLarge.copyWith(color: AppColors.primary)),
                ),
              ).animate().fadeIn(duration: 400.ms, delay: 800.ms),
            ],
          ),
        ),
      ),
    );
  }
}
