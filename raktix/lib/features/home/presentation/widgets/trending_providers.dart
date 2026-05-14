import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/router/app_router.dart';

class TrendingProviders extends StatelessWidget {
  const TrendingProviders({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data — will be replaced by Firestore query
    final providers = [
      {'name': 'Dr. Priya Sharma', 'category': 'Dermatologist', 'rating': 4.8, 'reviews': 245, 'price': 500, 'color': 0xFF3B82F6, 'icon': '🩺', 'distance': '1.2 km', 'available': true},
      {'name': 'Luxe Salon & Spa', 'category': 'Premium Salon', 'rating': 4.9, 'reviews': 812, 'price': 399, 'color': 0xFFEC4899, 'icon': '💇', 'distance': '0.8 km', 'available': true},
      {'name': 'InkCraft Studio', 'category': 'Tattoo Artist', 'rating': 4.7, 'reviews': 156, 'price': 1500, 'color': 0xFF8B5CF6, 'icon': '🎨', 'distance': '2.5 km', 'available': false},
      {'name': 'HealthFirst Labs', 'category': 'Diagnostic Center', 'rating': 4.6, 'reviews': 534, 'price': 299, 'color': 0xFF06B6D4, 'icon': '🔬', 'distance': '1.8 km', 'available': true},
      {'name': 'CleanPro Services', 'category': 'Home Cleaning', 'rating': 4.5, 'reviews': 320, 'price': 599, 'color': 0xFF10B981, 'icon': '🏠', 'distance': '3.0 km', 'available': true},
    ];

    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: providers.length,
        itemBuilder: (context, index) {
          final p = providers[index];
          final color = Color(p['color'] as int);
          return GestureDetector(
            onTap: () => context.push('/provider/mock_$index'),
            child: Container(
              width: 180, margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.darkCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.darkBorder, width: 0.5),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40, height: 40,
                        decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
                        child: Center(child: Text(p['icon'] as String, style: const TextStyle(fontSize: 20))),
                      ),
                      const Spacer(),
                      if (p['available'] == true) Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: AppColors.successSurface, borderRadius: BorderRadius.circular(6)),
                        child: Text('Open', style: AppTypography.labelSmall.copyWith(color: AppColors.success, fontSize: 9)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(p['name'] as String, style: AppTypography.labelLarge.copyWith(color: AppColors.textPrimaryDark), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 2),
                  Text(p['category'] as String, style: AppTypography.caption.copyWith(color: AppColors.textTertiaryDark)),
                  const Spacer(),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, color: AppColors.accent, size: 14),
                      const SizedBox(width: 3),
                      Text('${p['rating']}', style: AppTypography.labelSmall.copyWith(color: AppColors.textPrimaryDark)),
                      Text(' (${p['reviews']})', style: AppTypography.labelSmall.copyWith(color: AppColors.textTertiaryDark)),
                      const Spacer(),
                      Text('₹${p['price']}', style: AppTypography.labelLarge.copyWith(color: AppColors.primary)),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
