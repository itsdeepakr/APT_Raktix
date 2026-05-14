import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      {'title': 'Booking Confirmed', 'body': 'Your appointment with Dr. Priya Sharma is confirmed for today at 10:00 AM', 'time': '2 min ago', 'icon': Icons.check_circle_rounded, 'color': AppColors.success, 'read': false},
      {'title': 'Reminder', 'body': 'Your salon appointment at Luxe Salon is tomorrow at 3:00 PM. Don\'t forget!', 'time': '1 hour ago', 'icon': Icons.alarm_rounded, 'color': AppColors.warning, 'read': false},
      {'title': '50% OFF', 'body': 'Use code RAKTIX50 on your first booking. Valid till May 31!', 'time': '3 hours ago', 'icon': Icons.local_offer_rounded, 'color': AppColors.primary, 'read': true},
      {'title': 'Review Request', 'body': 'How was your visit to HealthFirst Labs? Leave a review and earn 20 loyalty points!', 'time': 'Yesterday', 'icon': Icons.star_rounded, 'color': AppColors.accent, 'read': true},
      {'title': 'Payment Received', 'body': '₹500 payment for Dr. Priya Sharma\'s consultation has been processed.', 'time': '2 days ago', 'icon': Icons.payments_rounded, 'color': AppColors.info, 'read': true},
    ];

    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(backgroundColor: Colors.transparent,
        title: Text('Notifications', style: AppTypography.headlineMedium.copyWith(color: AppColors.textPrimaryDark)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => context.pop()),
        actions: [
          TextButton(onPressed: () {}, child: Text('Mark all read', style: AppTypography.labelSmall.copyWith(color: AppColors.primary))),
        ]),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final n = notifications[index];
          final isRead = n['read'] as bool;
          return Container(
            margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: isRead ? AppColors.darkCard : AppColors.darkCard.withOpacity(0.8),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: isRead ? AppColors.darkBorder : (n['color'] as Color).withOpacity(0.2), width: 0.5)),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(width: 38, height: 38,
                decoration: BoxDecoration(color: (n['color'] as Color).withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
                child: Icon(n['icon'] as IconData, size: 18, color: n['color'] as Color)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(child: Text(n['title'] as String, style: AppTypography.labelMedium.copyWith(
                    color: AppColors.textPrimaryDark, fontWeight: isRead ? FontWeight.w500 : FontWeight.w700))),
                  if (!isRead) Container(width: 7, height: 7, decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle)),
                ]),
                const SizedBox(height: 3),
                Text(n['body'] as String, style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondaryDark), maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Text(n['time'] as String, style: AppTypography.caption.copyWith(color: AppColors.textTertiaryDark)),
              ])),
            ]),
          ).animate().fadeIn(duration: 300.ms, delay: Duration(milliseconds: 80 * index));
        },
      ),
    );
  }
}
