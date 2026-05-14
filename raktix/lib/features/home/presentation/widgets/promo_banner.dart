import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

class PromoBanner extends StatefulWidget {
  const PromoBanner({super.key});
  @override
  State<PromoBanner> createState() => _PromoBannerState();
}

class _PromoBannerState extends State<PromoBanner> {
  final _controller = PageController();
  int _current = 0;

  final _promos = [
    {'title': '50% OFF First Booking', 'subtitle': 'Use code RAKTIX50', 'gradient': AppColors.primaryGradient, 'icon': Icons.local_offer_rounded},
    {'title': 'Refer & Earn ₹100', 'subtitle': 'Share with friends', 'gradient': const LinearGradient(colors: [Color(0xFF10B981), Color(0xFF06B6D4)]), 'icon': Icons.group_add_rounded},
    {'title': 'Premium at ₹999/mo', 'subtitle': 'Unlimited bookings for businesses', 'gradient': AppColors.premiumGradient, 'icon': Icons.workspace_premium_rounded},
  ];

  @override
  void dispose() { _controller.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 140,
          child: PageView.builder(
            controller: _controller,
            onPageChanged: (i) => setState(() => _current = i),
            itemCount: _promos.length,
            itemBuilder: (context, index) {
              final p = _promos[index];
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: p['gradient'] as Gradient,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 20, offset: const Offset(0, 8))],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(p['title'] as String, style: AppTypography.headlineMedium.copyWith(color: Colors.white, fontWeight: FontWeight.w700)),
                          const SizedBox(height: 4),
                          Text(p['subtitle'] as String, style: AppTypography.bodyMedium.copyWith(color: Colors.white.withOpacity(0.85))),
                        ],
                      ),
                    ),
                    Icon(p['icon'] as IconData, size: 48, color: Colors.white.withOpacity(0.3)),
                  ],
                ),
              );
            },
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_promos.length, (i) => AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: _current == i ? 20 : 6, height: 6,
            decoration: BoxDecoration(
              color: _current == i ? AppColors.primary : AppColors.darkBorder,
              borderRadius: BorderRadius.circular(3),
            ),
          )),
        ),
      ],
    );
  }
}
