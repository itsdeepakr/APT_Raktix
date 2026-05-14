import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/router/app_router.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
          child: Column(children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: AppColors.darkCard, borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.darkBorder, width: 0.5)),
              child: Row(children: [
                Container(width: 60, height: 60,
                  decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(18)),
                  child: Center(child: Text('R', style: AppTypography.headlineLarge.copyWith(color: Colors.white, fontWeight: FontWeight.w800)))),
                const SizedBox(width: 16),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Raktix User', style: AppTypography.headlineSmall.copyWith(color: AppColors.textPrimaryDark)),
                  Text('+91 98765 43210', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondaryDark)),
                  const SizedBox(height: 6),
                  Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(color: AppColors.accent.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.stars_rounded, size: 13, color: AppColors.accent),
                      const SizedBox(width: 4),
                      Text('250 Points', style: AppTypography.labelSmall.copyWith(color: AppColors.accent)),
                    ])),
                ])),
                IconButton(onPressed: () => context.push(Routes.editProfile),
                  icon: const Icon(Icons.edit_rounded, color: AppColors.textSecondaryDark, size: 20)),
              ]),
            ).animate().fadeIn(duration: 400.ms),

            const SizedBox(height: 20),

            // Menu sections
            _Section(title: 'Account', items: [
              _MenuItem(icon: Icons.person_outline_rounded, label: 'Edit Profile', onTap: () => context.push(Routes.editProfile)),
              _MenuItem(icon: Icons.payments_outlined, label: 'Payment History', onTap: () => context.push(Routes.paymentHistory)),
              _MenuItem(icon: Icons.workspace_premium_outlined, label: 'Subscription Plans', onTap: () => context.push(Routes.plans), badge: 'PRO'),
              _MenuItem(icon: Icons.location_on_outlined, label: 'Saved Addresses', onTap: () {}),
            ]).animate().fadeIn(duration: 400.ms, delay: 100.ms),

            const SizedBox(height: 16),

            _Section(title: 'Engagement', items: [
              _MenuItem(icon: Icons.card_giftcard_rounded, label: 'Refer & Earn', onTap: () {}, badge: '₹100'),
              _MenuItem(icon: Icons.loyalty_rounded, label: 'Loyalty Rewards', onTap: () {}),
              _MenuItem(icon: Icons.favorite_outline_rounded, label: 'Favourites', onTap: () {}),
              _MenuItem(icon: Icons.rate_review_outlined, label: 'My Reviews', onTap: () {}),
            ]).animate().fadeIn(duration: 400.ms, delay: 200.ms),

            const SizedBox(height: 16),

            _Section(title: 'Support', items: [
              _MenuItem(icon: Icons.help_outline_rounded, label: 'Help & FAQ', onTap: () {}),
              _MenuItem(icon: Icons.chat_bubble_outline_rounded, label: 'Contact Us', onTap: () {}),
              _MenuItem(icon: Icons.info_outline_rounded, label: 'About Raktix', onTap: () {}),
              _MenuItem(icon: Icons.privacy_tip_outlined, label: 'Privacy Policy', onTap: () {}),
            ]).animate().fadeIn(duration: 400.ms, delay: 300.ms),

            const SizedBox(height: 16),

            GestureDetector(
              onTap: () => context.go(Routes.login),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(color: AppColors.errorSurface, borderRadius: BorderRadius.circular(14)),
                child: Center(child: Text('Sign Out', style: AppTypography.labelLarge.copyWith(color: AppColors.error))),
              ),
            ).animate().fadeIn(duration: 400.ms, delay: 400.ms),
          ]),
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title; final List<_MenuItem> items;
  const _Section({required this.title, required this.items});
  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: AppTypography.labelMedium.copyWith(color: AppColors.textTertiaryDark)),
      const SizedBox(height: 8),
      Container(
        decoration: BoxDecoration(color: AppColors.darkCard, borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.darkBorder, width: 0.5)),
        child: Column(children: items.asMap().entries.map((e) {
          final isLast = e.key == items.length - 1;
          return Column(children: [
            e.value,
            if (!isLast) const Divider(height: 0.5, color: AppColors.darkDivider, indent: 50),
          ]);
        }).toList()),
      ),
    ]);
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon; final String label; final VoidCallback onTap; final String? badge;
  const _MenuItem({required this.icon, required this.label, required this.onTap, this.badge});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        child: Row(children: [
          Icon(icon, size: 20, color: AppColors.textSecondaryDark),
          const SizedBox(width: 14),
          Text(label, style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimaryDark)),
          const Spacer(),
          if (badge != null) Container(
            margin: const EdgeInsets.only(right: 8),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(6)),
            child: Text(badge!, style: AppTypography.labelSmall.copyWith(color: AppColors.primary, fontSize: 9)),
          ),
          const Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.textTertiaryDark),
        ]),
      ),
    );
  }
}
