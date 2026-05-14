import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/router/app_router.dart';
import '../widgets/category_carousel.dart';
import '../widgets/trending_providers.dart';
import '../widgets/promo_banner.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: CustomScrollView(
        slivers: [
          // Header
          SliverToBoxAdapter(
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Good Morning 👋', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondaryDark)),
                              const SizedBox(height: 2),
                              Text('Find & Book Services', style: AppTypography.headlineLarge.copyWith(color: AppColors.textPrimaryDark)),
                            ],
                          ),
                        ),
                        // Notification bell
                        GestureDetector(
                          onTap: () => context.push(Routes.notifications),
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.darkCard,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: AppColors.darkBorder, width: 0.5),
                            ),
                            child: Stack(
                              children: [
                                const Icon(Icons.notifications_outlined, color: AppColors.textSecondaryDark, size: 22),
                                Positioned(top: 0, right: 0, child: Container(
                                  width: 8, height: 8,
                                  decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                                )),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ).animate().fadeIn(duration: 500.ms),

                    const SizedBox(height: 20),

                    // Search bar
                    GestureDetector(
                      onTap: () => context.push(Routes.search),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        decoration: BoxDecoration(
                          color: AppColors.darkCard,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.darkBorder, width: 0.5),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.search_rounded, color: AppColors.textTertiaryDark, size: 22),
                            const SizedBox(width: 12),
                            Text('Search doctors, salons, services...', style: AppTypography.bodyMedium.copyWith(color: AppColors.textTertiaryDark)),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(8)),
                              child: const Icon(Icons.tune_rounded, color: AppColors.primary, size: 16),
                            ),
                          ],
                        ),
                      ),
                    ).animate().fadeIn(duration: 500.ms, delay: 200.ms).slideY(begin: 0.1, end: 0),
                  ],
                ),
              ),
            ),
          ),

          // Promo Banner
          SliverToBoxAdapter(
            child: const PromoBanner().animate().fadeIn(duration: 500.ms, delay: 300.ms),
          ),

          // Categories
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
              child: Text('Categories', style: AppTypography.headlineSmall.copyWith(color: AppColors.textPrimaryDark)),
            ).animate().fadeIn(duration: 400.ms, delay: 400.ms),
          ),
          SliverToBoxAdapter(
            child: const CategoryCarousel().animate().fadeIn(duration: 500.ms, delay: 500.ms),
          ),

          // Quick Actions
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 12),
              child: Row(
                children: [
                  Expanded(child: _QuickAction(icon: Icons.replay_rounded, label: 'Book Again', color: AppColors.info, onTap: () {})),
                  const SizedBox(width: 12),
                  Expanded(child: _QuickAction(icon: Icons.favorite_rounded, label: 'Favourites', color: AppColors.primary, onTap: () {})),
                  const SizedBox(width: 12),
                  Expanded(child: _QuickAction(icon: Icons.card_giftcard_rounded, label: 'Refer & Earn', color: AppColors.accent, onTap: () {})),
                ],
              ),
            ).animate().fadeIn(duration: 500.ms, delay: 600.ms),
          ),

          // Trending
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Trending Near You', style: AppTypography.headlineSmall.copyWith(color: AppColors.textPrimaryDark)),
                  TextButton(onPressed: () => context.push(Routes.search), child: Text('See All', style: AppTypography.labelMedium.copyWith(color: AppColors.primary))),
                ],
              ),
            ).animate().fadeIn(duration: 400.ms, delay: 700.ms),
          ),
          SliverToBoxAdapter(
            child: const TrendingProviders().animate().fadeIn(duration: 500.ms, delay: 800.ms),
          ),

          // Bottom padding for nav bar
          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickAction({required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withOpacity(0.15), width: 0.5),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 6),
            Text(label, style: AppTypography.labelSmall.copyWith(color: color)),
          ],
        ),
      ),
    );
  }
}
