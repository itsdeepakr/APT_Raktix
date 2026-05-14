import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

class PaymentHistoryScreen extends StatelessWidget {
  const PaymentHistoryScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final payments = [
      {'provider': 'Dr. Priya Sharma', 'amount': 500, 'method': 'UPI', 'date': '14 May 2026', 'status': 'Paid', 'icon': '🩺'},
      {'provider': 'Luxe Salon', 'amount': 699, 'method': 'Card', 'date': '12 May 2026', 'status': 'Paid', 'icon': '💇'},
      {'provider': 'HealthFirst Labs', 'amount': 299, 'method': 'UPI', 'date': '10 May 2026', 'status': 'Paid', 'icon': '🔬'},
      {'provider': 'CleanPro', 'amount': 1499, 'method': 'Wallet', 'date': '8 May 2026', 'status': 'Refunded', 'icon': '🏠'},
    ];

    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(backgroundColor: Colors.transparent,
        title: Text('Payment History', style: AppTypography.headlineMedium.copyWith(color: AppColors.textPrimaryDark)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => context.pop())),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: payments.length,
        itemBuilder: (context, index) {
          final p = payments[index];
          final isRefund = p['status'] == 'Refunded';
          return Container(
            margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppColors.darkCard, borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.darkBorder, width: 0.5)),
            child: Row(children: [
              Container(width: 44, height: 44, decoration: BoxDecoration(color: AppColors.darkElevated, borderRadius: BorderRadius.circular(12)),
                child: Center(child: Text(p['icon'] as String, style: const TextStyle(fontSize: 22)))),
              const SizedBox(width: 14),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(p['provider'] as String, style: AppTypography.labelLarge.copyWith(color: AppColors.textPrimaryDark)),
                Row(children: [
                  Text(p['method'] as String, style: AppTypography.caption.copyWith(color: AppColors.textTertiaryDark)),
                  const SizedBox(width: 8),
                  Text('•', style: TextStyle(color: AppColors.textTertiaryDark)),
                  const SizedBox(width: 8),
                  Text(p['date'] as String, style: AppTypography.caption.copyWith(color: AppColors.textTertiaryDark)),
                ]),
              ])),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text('${isRefund ? '+' : '-'}₹${p['amount']}', style: AppTypography.labelLarge.copyWith(
                  color: isRefund ? AppColors.success : AppColors.textPrimaryDark)),
                Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(color: (isRefund ? AppColors.success : AppColors.primary).withOpacity(0.12), borderRadius: BorderRadius.circular(4)),
                  child: Text(p['status'] as String, style: AppTypography.labelSmall.copyWith(
                    color: isRefund ? AppColors.success : AppColors.primary, fontSize: 9))),
              ]),
            ]),
          );
        },
      ),
    );
  }
}
