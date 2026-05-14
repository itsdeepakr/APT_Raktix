import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/gradient_button.dart';

class PlansScreen extends StatefulWidget {
  const PlansScreen({super.key});
  @override
  State<PlansScreen> createState() => _PlansScreenState();
}

class _PlansScreenState extends State<PlansScreen> {
  int _selectedPlan = 1; // Pro default

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(backgroundColor: Colors.transparent,
        title: Text('Subscription Plans', style: AppTypography.headlineMedium.copyWith(color: AppColors.textPrimaryDark)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => context.pop())),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          Text('Choose the right plan for your business', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondaryDark), textAlign: TextAlign.center),
          const SizedBox(height: 20),

          _PlanCard(
            index: 0, selected: _selectedPlan, onTap: () => setState(() => _selectedPlan = 0),
            name: 'Free', price: '₹0', period: '/forever',
            features: ['50 bookings/month', 'Basic calendar', 'Email support', 'Single staff'],
            color: AppColors.textTertiaryDark,
          ).animate().fadeIn(duration: 400.ms),

          const SizedBox(height: 12),

          _PlanCard(
            index: 1, selected: _selectedPlan, onTap: () => setState(() => _selectedPlan = 1),
            name: 'Pro', price: '₹999', period: '/month', badge: 'POPULAR',
            features: ['Unlimited bookings', 'Advanced analytics', 'Priority support', 'Multi-staff scheduling', 'Marketing tools', 'Commission tracker'],
            color: AppColors.primary,
          ).animate().fadeIn(duration: 400.ms, delay: 100.ms),

          const SizedBox(height: 12),

          _PlanCard(
            index: 2, selected: _selectedPlan, onTap: () => setState(() => _selectedPlan = 2),
            name: 'Business', price: '₹2,499', period: '/month',
            features: ['Everything in Pro', 'White-label branding', 'API access', 'Dedicated manager', 'Custom reports', 'Multi-branch support'],
            color: AppColors.accent,
          ).animate().fadeIn(duration: 400.ms, delay: 200.ms),

          const SizedBox(height: 12),

          _PlanCard(
            index: 3, selected: _selectedPlan, onTap: () => setState(() => _selectedPlan = 3),
            name: 'Enterprise', price: '₹4,999', period: '/month',
            features: ['Everything in Business', 'SLA guarantee', 'Custom integrations', 'Unlimited branches', 'Advanced security', 'Audit logs'],
            color: AppColors.secondary,
          ).animate().fadeIn(duration: 400.ms, delay: 300.ms),

          const SizedBox(height: 24),

          GradientButton(
            text: _selectedPlan == 0 ? 'Current Plan' : 'Start 14-Day Free Trial',
            icon: _selectedPlan == 0 ? Icons.check_rounded : Icons.rocket_launch_rounded,
            onPressed: _selectedPlan == 0 ? null : () {
              context.showSnackBar('Trial activated! Welcome to ${['Free', 'Pro', 'Business', 'Enterprise'][_selectedPlan]}');
            },
          ),

          const SizedBox(height: 12),
          Text('Cancel anytime. No lock-in contracts.', style: AppTypography.caption.copyWith(color: AppColors.textTertiaryDark), textAlign: TextAlign.center),
        ]),
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final int index; final int selected; final VoidCallback onTap;
  final String name; final String price; final String period; final String? badge;
  final List<String> features; final Color color;

  const _PlanCard({required this.index, required this.selected, required this.onTap,
    required this.name, required this.price, required this.period, this.badge,
    required this.features, required this.color});

  @override
  Widget build(BuildContext context) {
    final isSelected = index == selected;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.08) : AppColors.darkCard,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: isSelected ? color.withOpacity(0.4) : AppColors.darkBorder, width: isSelected ? 1.5 : 0.5),
          boxShadow: isSelected ? [BoxShadow(color: color.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 8))] : null,
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text(name, style: AppTypography.headlineSmall.copyWith(color: isSelected ? color : AppColors.textPrimaryDark)),
            if (badge != null) ...[
              const SizedBox(width: 8),
              Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(gradient: AppColors.premiumGradient, borderRadius: BorderRadius.circular(6)),
                child: Text(badge!, style: AppTypography.labelSmall.copyWith(color: Colors.white, fontSize: 8, fontWeight: FontWeight.w700))),
            ],
            const Spacer(),
            Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text(price, style: AppTypography.headlineLarge.copyWith(color: isSelected ? color : AppColors.textPrimaryDark)),
              Text(period, style: AppTypography.caption.copyWith(color: AppColors.textTertiaryDark)),
            ]),
          ]),
          const SizedBox(height: 12),
          ...features.map((f) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(children: [
              Icon(Icons.check_circle_rounded, size: 15, color: isSelected ? color : AppColors.textTertiaryDark),
              const SizedBox(width: 8),
              Text(f, style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondaryDark)),
            ]),
          )),
        ]),
      ),
    );
  }
}

// Extension for snackbar
extension _ContextExt on BuildContext {
  void showSnackBar(String message) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16)),
    );
  }
}
