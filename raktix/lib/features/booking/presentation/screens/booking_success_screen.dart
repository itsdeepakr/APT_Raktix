import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:confetti/confetti.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/router/app_router.dart';

class BookingSuccessScreen extends StatefulWidget {
  final String bookingId;
  const BookingSuccessScreen({super.key, required this.bookingId});
  @override
  State<BookingSuccessScreen> createState() => _BookingSuccessScreenState();
}

class _BookingSuccessScreenState extends State<BookingSuccessScreen> {
  late ConfettiController _confetti;

  @override
  void initState() {
    super.initState();
    _confetti = ConfettiController(duration: const Duration(seconds: 3))..play();
  }

  @override
  void dispose() { _confetti.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Spacer(),
                  // Success icon
                  Container(
                    width: 100, height: 100,
                    decoration: BoxDecoration(color: AppColors.successSurface, shape: BoxShape.circle,
                      boxShadow: [BoxShadow(color: AppColors.success.withOpacity(0.3), blurRadius: 40)]),
                    child: const Icon(Icons.check_rounded, color: AppColors.success, size: 52),
                  ).animate().scale(begin: const Offset(0, 0), end: const Offset(1, 1), duration: 600.ms, curve: Curves.elasticOut),

                  const SizedBox(height: 28),
                  Text('Booking Confirmed! 🎉', style: AppTypography.headlineLarge.copyWith(color: AppColors.textPrimaryDark))
                      .animate().fadeIn(duration: 500.ms, delay: 400.ms),
                  const SizedBox(height: 8),
                  Text('Your appointment has been booked successfully', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondaryDark), textAlign: TextAlign.center)
                      .animate().fadeIn(duration: 500.ms, delay: 600.ms),

                  const SizedBox(height: 28),

                  // Booking card
                  GlassCard(
                    child: Column(children: [
                      Row(children: [
                        Container(width: 40, height: 40, decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
                          child: const Center(child: Text('🩺', style: TextStyle(fontSize: 20)))),
                        const SizedBox(width: 12),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('Dr. Priya Sharma', style: AppTypography.labelLarge.copyWith(color: AppColors.textPrimaryDark)),
                          Text('General Consultation', style: AppTypography.caption.copyWith(color: AppColors.textSecondaryDark)),
                        ])),
                      ]),
                      const SizedBox(height: 14), const Divider(color: AppColors.darkDivider),
                      const SizedBox(height: 10),
                      Row(children: [
                        _InfoTile(icon: Icons.calendar_today_rounded, label: 'Today'),
                        const SizedBox(width: 20),
                        _InfoTile(icon: Icons.schedule_rounded, label: '10:00 AM'),
                        const SizedBox(width: 20),
                        _InfoTile(icon: Icons.payments_rounded, label: '₹500'),
                      ]),
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: AppColors.darkElevated, borderRadius: BorderRadius.circular(8)),
                        child: Text('ID: ${widget.bookingId.substring(0, 16).toUpperCase()}',
                          style: AppTypography.caption.copyWith(color: AppColors.textTertiaryDark, letterSpacing: 1)),
                      ),
                    ]),
                  ).animate().fadeIn(duration: 500.ms, delay: 800.ms).slideY(begin: 0.1, end: 0),

                  const Spacer(),

                  Row(children: [
                    Expanded(child: GradientButton(text: 'Add to Calendar', icon: Icons.event_rounded, outlined: true, onPressed: () {})),
                    const SizedBox(width: 12),
                    Expanded(child: GradientButton(text: 'Share', icon: Icons.share_rounded, outlined: true, onPressed: () {})),
                  ]).animate().fadeIn(duration: 400.ms, delay: 1000.ms),

                  const SizedBox(height: 12),
                  GradientButton(text: 'Back to Home', onPressed: () => context.go(Routes.home))
                      .animate().fadeIn(duration: 400.ms, delay: 1100.ms),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          // Confetti
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confetti,
              blastDirectionality: BlastDirectionality.explosive,
              emissionFrequency: 0.05, numberOfParticles: 20,
              gravity: 0.2, colors: const [AppColors.primary, AppColors.accent, AppColors.success, AppColors.secondary, AppColors.info],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon; final String label;
  const _InfoTile({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Icon(icon, size: 14, color: AppColors.textTertiaryDark),
      const SizedBox(width: 5),
      Text(label, style: AppTypography.labelMedium.copyWith(color: AppColors.textSecondaryDark)),
    ]);
  }
}
