import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/gradient_button.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(backgroundColor: Colors.transparent,
        title: Text('Edit Profile', style: AppTypography.headlineMedium.copyWith(color: AppColors.textPrimaryDark)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => context.pop())),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Avatar
          Center(child: Stack(children: [
            Container(width: 90, height: 90,
              decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(28)),
              child: Center(child: Text('R', style: AppTypography.displaySmall.copyWith(color: Colors.white)))),
            Positioned(bottom: 0, right: 0, child: Container(width: 30, height: 30,
              decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle, border: Border.all(color: AppColors.darkBg, width: 3)),
              child: const Icon(Icons.camera_alt_rounded, size: 14, color: Colors.white))),
          ])),
          const SizedBox(height: 28),
          _Field(label: 'Full Name', hint: 'Enter your name', icon: Icons.person_outline_rounded),
          _Field(label: 'Email', hint: 'Enter email address', icon: Icons.email_outlined),
          _Field(label: 'Phone', hint: '+91 98765 43210', icon: Icons.phone_outlined, enabled: false),
          _Field(label: 'City', hint: 'Select your city', icon: Icons.location_city_rounded),
          const SizedBox(height: 24),
          GradientButton(text: 'Save Changes', icon: Icons.check_rounded, onPressed: () => context.pop()),
        ]),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final String label; final String hint; final IconData icon; final bool enabled;
  const _Field({required this.label, required this.hint, required this.icon, this.enabled = true});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: AppTypography.labelMedium.copyWith(color: AppColors.textSecondaryDark)),
        const SizedBox(height: 6),
        TextField(
          enabled: enabled,
          style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimaryDark),
          decoration: InputDecoration(hintText: hint, prefixIcon: Icon(icon, size: 20, color: AppColors.textTertiaryDark),
            filled: true, fillColor: enabled ? AppColors.darkCard : AppColors.darkElevated,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none)),
        ),
      ]),
    );
  }
}
