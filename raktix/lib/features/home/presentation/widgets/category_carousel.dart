import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/router/app_router.dart';

class CategoryCarousel extends StatelessWidget {
  const CategoryCarousel({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        itemCount: AppConstants.serviceCategories.length,
        itemBuilder: (context, index) {
          final cat = AppConstants.serviceCategories[index];
          final color = Color(cat['color'] as int);
          return GestureDetector(
            onTap: () => context.push(Routes.search, extra: cat['id']),
            child: Container(
              width: 80, margin: const EdgeInsets.only(right: 12),
              child: Column(
                children: [
                  Container(
                    width: 56, height: 56,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: color.withOpacity(0.2), width: 0.5),
                    ),
                    child: Center(child: Text(cat['icon'] as String, style: const TextStyle(fontSize: 26))),
                  ),
                  const SizedBox(height: 8),
                  Text(cat['name'] as String, style: AppTypography.labelSmall.copyWith(color: AppColors.textSecondaryDark),
                    textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
