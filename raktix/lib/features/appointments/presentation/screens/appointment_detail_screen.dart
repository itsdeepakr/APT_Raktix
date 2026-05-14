import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../../core/widgets/glass_card.dart';

class AppointmentDetailScreen extends StatelessWidget {
  final String appointmentId;
  const AppointmentDetailScreen({super.key, required this.appointmentId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(backgroundColor: Colors.transparent,
        title: Text('Booking Details', style: AppTypography.headlineMedium.copyWith(color: AppColors.textPrimaryDark)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => context.pop())),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          GlassCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Container(width: 50, height: 50, decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.12), borderRadius: BorderRadius.circular(14)),
                  child: const Center(child: Text('🩺', style: TextStyle(fontSize: 24)))),
                const SizedBox(width: 14),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Dr. Priya Sharma', style: AppTypography.headlineSmall.copyWith(color: AppColors.textPrimaryDark)),
                  Text('Dermatologist', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondaryDark)),
                ])),
                Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(color: AppColors.successSurface, borderRadius: BorderRadius.circular(8)),
                  child: Text('Confirmed', style: AppTypography.labelSmall.copyWith(color: AppColors.success))),
              ]),
              const SizedBox(height: 16), const Divider(color: AppColors.darkDivider),
              const SizedBox(height: 12),
              _DetailRow(icon: Icons.medical_services_rounded, label: 'Service', value: 'General Consultation'),
              _DetailRow(icon: Icons.calendar_today_rounded, label: 'Date', value: 'Today, 14 May 2026'),
              _DetailRow(icon: Icons.schedule_rounded, label: 'Time', value: '10:00 AM - 10:30 AM'),
              _DetailRow(icon: Icons.location_on_rounded, label: 'Location', value: 'Koramangala, Bengaluru'),
              _DetailRow(icon: Icons.payments_rounded, label: 'Amount', value: '₹500'),
              _DetailRow(icon: Icons.qr_code_rounded, label: 'Booking ID', value: appointmentId.substring(0, 12).toUpperCase()),
            ]),
          ),
          const SizedBox(height: 20),
          Row(children: [
            Expanded(child: GradientButton(text: 'Reschedule', icon: Icons.edit_calendar_rounded, outlined: true, onPressed: () {})),
            const SizedBox(width: 12),
            Expanded(child: GradientButton(text: 'Cancel', icon: Icons.close_rounded, outlined: true,
              gradient: const LinearGradient(colors: [AppColors.error, AppColors.error]), onPressed: () {})),
          ]),
          const SizedBox(height: 12),
          GradientButton(text: 'Contact Provider', icon: Icons.chat_rounded, onPressed: () {}),
        ]),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon; final String label; final String value;
  const _DetailRow({required this.icon, required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(children: [
        Icon(icon, size: 16, color: AppColors.textTertiaryDark),
        const SizedBox(width: 10),
        Text(label, style: AppTypography.bodyMedium.copyWith(color: AppColors.textTertiaryDark)),
        const Spacer(),
        Text(value, style: AppTypography.labelMedium.copyWith(color: AppColors.textPrimaryDark)),
      ]),
    );
  }
}
