import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/router/app_router.dart';

class BookingConfirmScreen extends StatefulWidget {
  final Map<String, dynamic> bookingData;
  const BookingConfirmScreen({super.key, required this.bookingData});
  @override
  State<BookingConfirmScreen> createState() => _BookingConfirmScreenState();
}

class _BookingConfirmScreenState extends State<BookingConfirmScreen> {
  String _paymentMethod = 'upi';
  final _couponController = TextEditingController();
  bool _gstInvoice = false;
  bool _isLoading = false;

  @override
  void dispose() { _couponController.dispose(); super.dispose(); }

  Future<void> _confirmBooking() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) context.push(Routes.bookingSuccess, extra: 'booking_${DateTime.now().millisecondsSinceEpoch}');
  }

  @override
  Widget build(BuildContext context) {
    final service = widget.bookingData['service'] as Map<String, dynamic>?;
    final price = service?['price'] ?? 500;
    final gst = (price * 0.18).round();
    final total = price + (_gstInvoice ? gst : 0);

    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(backgroundColor: Colors.transparent,
        title: Text('Confirm Booking', style: AppTypography.headlineMedium.copyWith(color: AppColors.textPrimaryDark)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => context.pop())),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Booking summary
            GlassCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Container(width: 44, height: 44, decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
                    child: const Center(child: Text('🩺', style: TextStyle(fontSize: 22)))),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(service?['name'] ?? 'Consultation', style: AppTypography.labelLarge.copyWith(color: AppColors.textPrimaryDark)),
                    Text('Dr. Priya Sharma', style: AppTypography.caption.copyWith(color: AppColors.textSecondaryDark)),
                  ])),
                ]),
                const SizedBox(height: 14), const Divider(color: AppColors.darkDivider),
                const SizedBox(height: 10),
                Row(children: [
                  const Icon(Icons.calendar_today_rounded, size: 15, color: AppColors.textTertiaryDark),
                  const SizedBox(width: 8),
                  Text(widget.bookingData['date']?.toString().substring(0, 10) ?? 'Today', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondaryDark)),
                  const SizedBox(width: 20),
                  const Icon(Icons.schedule_rounded, size: 15, color: AppColors.textTertiaryDark),
                  const SizedBox(width: 8),
                  Text(widget.bookingData['slot']?.toString() ?? '10:00 AM', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondaryDark)),
                ]),
              ]),
            ).animate().fadeIn(duration: 400.ms),

            const SizedBox(height: 20),

            // Coupon code
            Text('Promo Code', style: AppTypography.labelLarge.copyWith(color: AppColors.textSecondaryDark)),
            const SizedBox(height: 8),
            Row(children: [
              Expanded(child: TextField(controller: _couponController,
                style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimaryDark),
                decoration: InputDecoration(hintText: 'Enter coupon code', filled: true, fillColor: AppColors.darkCard,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12)))),
              const SizedBox(width: 10),
              GestureDetector(onTap: () {},
                child: Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                  decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(12)),
                  child: Text('Apply', style: AppTypography.labelMedium.copyWith(color: AppColors.primary)))),
            ]).animate().fadeIn(duration: 400.ms, delay: 200.ms),

            const SizedBox(height: 24),

            // Payment method
            Text('Payment Method', style: AppTypography.labelLarge.copyWith(color: AppColors.textSecondaryDark)),
            const SizedBox(height: 10),
            ...[
              _PaymentOption(icon: Icons.account_balance_wallet_rounded, label: 'UPI (GPay / PhonePe)', value: 'upi', selected: _paymentMethod, onTap: (v) => setState(() => _paymentMethod = v)),
              _PaymentOption(icon: Icons.credit_card_rounded, label: 'Credit / Debit Card', value: 'card', selected: _paymentMethod, onTap: (v) => setState(() => _paymentMethod = v)),
              _PaymentOption(icon: Icons.store_rounded, label: 'Pay at Venue', value: 'cod', selected: _paymentMethod, onTap: (v) => setState(() => _paymentMethod = v)),
            ].animate(interval: 100.ms).fadeIn(duration: 300.ms),

            const SizedBox(height: 16),

            // GST toggle
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(color: AppColors.darkCard, borderRadius: BorderRadius.circular(12)),
              child: Row(children: [
                const Icon(Icons.receipt_long_rounded, size: 18, color: AppColors.textSecondaryDark),
                const SizedBox(width: 10),
                Text('GST Invoice', style: AppTypography.labelMedium.copyWith(color: AppColors.textSecondaryDark)),
                const Spacer(),
                Switch.adaptive(value: _gstInvoice, onChanged: (v) => setState(() => _gstInvoice = v),
                  activeColor: AppColors.primary),
              ]),
            ),

            const SizedBox(height: 24),

            // Price breakdown
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.darkCard, borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.darkBorder, width: 0.5)),
              child: Column(children: [
                _PriceRow(label: 'Service Fee', value: '₹$price'),
                if (_gstInvoice) _PriceRow(label: 'GST (18%)', value: '₹$gst'),
                _PriceRow(label: 'Platform Fee', value: '₹0', highlight: true),
                const Divider(color: AppColors.darkDivider, height: 20),
                _PriceRow(label: 'Total', value: '₹$total', isBold: true),
              ]),
            ).animate().fadeIn(duration: 400.ms, delay: 400.ms),

            const SizedBox(height: 24),

            GradientButton(text: 'Confirm & Pay ₹$total', icon: Icons.lock_rounded, isLoading: _isLoading,
              onPressed: _isLoading ? null : _confirmBooking).animate().fadeIn(duration: 400.ms, delay: 500.ms),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class _PaymentOption extends StatelessWidget {
  final IconData icon; final String label; final String value; final String selected; final ValueChanged<String> onTap;
  const _PaymentOption({required this.icon, required this.label, required this.value, required this.selected, required this.onTap});
  @override
  Widget build(BuildContext context) {
    final isSelected = selected == value;
    return GestureDetector(
      onTap: () => onTap(value),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primarySurface : AppColors.darkCard, borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? AppColors.primary.withOpacity(0.3) : AppColors.darkBorder, width: isSelected ? 1 : 0.5)),
        child: Row(children: [
          Icon(icon, size: 20, color: isSelected ? AppColors.primary : AppColors.textSecondaryDark),
          const SizedBox(width: 12),
          Text(label, style: AppTypography.labelMedium.copyWith(color: isSelected ? AppColors.primary : AppColors.textSecondaryDark)),
          const Spacer(),
          Container(width: 18, height: 18, decoration: BoxDecoration(shape: BoxShape.circle,
            border: Border.all(color: isSelected ? AppColors.primary : AppColors.darkBorder, width: 2)),
            child: isSelected ? Center(child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle))) : null),
        ]),
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label; final String value; final bool isBold; final bool highlight;
  const _PriceRow({required this.label, required this.value, this.isBold = false, this.highlight = false});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: (isBold ? AppTypography.labelLarge : AppTypography.bodyMedium).copyWith(color: AppColors.textSecondaryDark)),
        Text(value, style: (isBold ? AppTypography.price.copyWith(fontSize: 18) : AppTypography.labelLarge).copyWith(
          color: highlight ? AppColors.success : isBold ? AppColors.primary : AppColors.textPrimaryDark)),
      ]),
    );
  }
}
