import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../../core/router/app_router.dart';

class ProviderDetailScreen extends StatelessWidget {
  final String providerId;
  const ProviderDetailScreen({super.key, required this.providerId});

  @override
  Widget build(BuildContext context) {
    // Mock data
    final services = [
      {'name': 'General Consultation', 'duration': '30 min', 'price': 500, 'desc': 'Full health checkup and consultation'},
      {'name': 'Follow-up Visit', 'duration': '15 min', 'price': 300, 'desc': 'Quick follow-up on previous visit'},
      {'name': 'Skin Treatment', 'duration': '45 min', 'price': 1200, 'desc': 'Advanced dermatology treatment'},
      {'name': 'Lab Tests Package', 'duration': '20 min', 'price': 800, 'desc': 'Complete blood panel + vitals'},
    ];

    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: CustomScrollView(
        slivers: [
          // Hero header
          SliverAppBar(
            expandedHeight: 260, pinned: true,
            backgroundColor: AppColors.darkSurface,
            leading: GestureDetector(
              onTap: () => context.pop(),
              child: Container(margin: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.black45, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.arrow_back_rounded, color: Colors.white)),
            ),
            actions: [
              Container(margin: const EdgeInsets.all(8), padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.black45, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.favorite_border_rounded, color: Colors.white, size: 20)),
              Container(margin: const EdgeInsets.only(right: 8, top: 8, bottom: 8), padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.black45, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.share_rounded, color: Colors.white, size: 20)),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(gradient: LinearGradient(
                  begin: Alignment.topCenter, end: Alignment.bottomCenter,
                  colors: [AppColors.primary.withOpacity(0.3), AppColors.darkBg],
                )),
                child: Center(
                  child: Container(width: 80, height: 80,
                    decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.15), borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppColors.primary.withOpacity(0.3))),
                    child: const Center(child: Text('🩺', style: TextStyle(fontSize: 40)))),
                ),
              ),
            ),
          ),

          // Provider info
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text('Dr. Priya Sharma', style: AppTypography.headlineLarge.copyWith(color: AppColors.textPrimaryDark))),
                      Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: AppColors.successSurface, borderRadius: BorderRadius.circular(8)),
                        child: Row(children: [
                          const Icon(Icons.verified, color: AppColors.success, size: 14),
                          const SizedBox(width: 4),
                          Text('Verified', style: AppTypography.labelSmall.copyWith(color: AppColors.success)),
                        ])),
                    ],
                  ).animate().fadeIn(duration: 400.ms),
                  const SizedBox(height: 4),
                  Text('Dermatologist • 12 yrs exp', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondaryDark)),
                  const SizedBox(height: 12),
                  // Stats row
                  Row(
                    children: [
                      _Stat(icon: Icons.star_rounded, value: '4.8', label: '245 reviews', color: AppColors.accent),
                      const SizedBox(width: 16),
                      _Stat(icon: Icons.location_on_rounded, value: '1.2 km', label: 'Koramangala', color: AppColors.info),
                      const SizedBox(width: 16),
                      _Stat(icon: Icons.schedule_rounded, value: '9-6 PM', label: 'Mon-Sat', color: AppColors.success),
                    ],
                  ).animate().fadeIn(duration: 400.ms, delay: 200.ms),
                  const SizedBox(height: 20),
                  Text('Services', style: AppTypography.headlineSmall.copyWith(color: AppColors.textPrimaryDark)),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),

          // Services list
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final s = services[index];
              return Container(
                margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: AppColors.darkCard, borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.darkBorder, width: 0.5)),
                child: Row(
                  children: [
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(s['name'] as String, style: AppTypography.labelLarge.copyWith(color: AppColors.textPrimaryDark)),
                      const SizedBox(height: 2),
                      Text(s['desc'] as String, style: AppTypography.caption.copyWith(color: AppColors.textTertiaryDark)),
                      const SizedBox(height: 6),
                      Row(children: [
                        Icon(Icons.schedule_rounded, size: 13, color: AppColors.textTertiaryDark),
                        const SizedBox(width: 4),
                        Text(s['duration'] as String, style: AppTypography.labelSmall.copyWith(color: AppColors.textTertiaryDark)),
                      ]),
                    ])),
                    Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      Text('₹${s['price']}', style: AppTypography.price.copyWith(color: AppColors.primary, fontSize: 18)),
                      const SizedBox(height: 6),
                      GestureDetector(
                        onTap: () => context.push(Routes.slotSelection, extra: {'providerId': providerId, 'service': s}),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                          decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(8)),
                          child: Text('Book', style: AppTypography.labelSmall.copyWith(color: Colors.white)),
                        ),
                      ),
                    ]),
                  ],
                ),
              ).animate().fadeIn(duration: 300.ms, delay: Duration(milliseconds: 100 * index));
            }, childCount: services.length),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final IconData icon; final String value; final String label; final Color color;
  const _Stat({required this.icon, required this.value, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Icon(icon, size: 16, color: color),
      const SizedBox(width: 4),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(value, style: AppTypography.labelMedium.copyWith(color: AppColors.textPrimaryDark)),
        Text(label, style: TextStyle(fontSize: 9, color: AppColors.textTertiaryDark)),
      ]),
    ]);
  }
}
