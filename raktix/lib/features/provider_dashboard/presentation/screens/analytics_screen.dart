import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(backgroundColor: Colors.transparent,
        title: Text('Analytics', style: AppTypography.headlineMedium.copyWith(color: AppColors.textPrimaryDark)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => context.pop())),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Revenue trend
          Text('Revenue Trend', style: AppTypography.headlineSmall.copyWith(color: AppColors.textPrimaryDark)),
          const SizedBox(height: 14),
          Container(
            height: 200, padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.darkCard, borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.darkBorder, width: 0.5)),
            child: LineChart(LineChartData(
              gridData: FlGridData(show: true, drawVerticalLine: false, horizontalInterval: 10000,
                getDrawingHorizontalLine: (_) => FlLine(color: AppColors.darkBorder, strokeWidth: 0.5)),
              titlesData: FlTitlesData(
                leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 40,
                  getTitlesWidget: (v, _) => Text('${(v / 1000).toInt()}k', style: AppTypography.labelSmall.copyWith(color: AppColors.textTertiaryDark, fontSize: 9)))),
                bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 24,
                  getTitlesWidget: (v, _) => Text(['Jan','Feb','Mar','Apr','May','Jun'][v.toInt() % 6], style: AppTypography.labelSmall.copyWith(color: AppColors.textTertiaryDark, fontSize: 9)))),
                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              borderData: FlBorderData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: const [FlSpot(0, 15000), FlSpot(1, 22000), FlSpot(2, 18000), FlSpot(3, 28000), FlSpot(4, 35000), FlSpot(5, 42000)],
                  isCurved: true, color: AppColors.primary, barWidth: 2.5, dotData: const FlDotData(show: false),
                  belowBarData: BarAreaData(show: true, gradient: LinearGradient(
                    colors: [AppColors.primary.withOpacity(0.2), AppColors.primary.withOpacity(0)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
                ),
              ],
            )),
          ),

          const SizedBox(height: 24),

          // Top services
          Text('Top Services', style: AppTypography.headlineSmall.copyWith(color: AppColors.textPrimaryDark)),
          const SizedBox(height: 12),
          ...[
            _ServiceStat(name: 'General Consultation', bookings: 45, revenue: 22500, pct: 0.4),
            _ServiceStat(name: 'Skin Treatment', bookings: 28, revenue: 33600, pct: 0.3),
            _ServiceStat(name: 'Follow-up Visit', bookings: 32, revenue: 9600, pct: 0.2),
            _ServiceStat(name: 'Lab Tests Package', bookings: 12, revenue: 9600, pct: 0.1),
          ],

          const SizedBox(height: 24),

          // Metrics
          Row(children: [
            Expanded(child: _MetricCard(label: 'No-Show Rate', value: '4.2%', trend: '-1.2%', isPositive: true, icon: Icons.person_off_rounded)),
            const SizedBox(width: 12),
            Expanded(child: _MetricCard(label: 'Fill Rate', value: '87%', trend: '+5%', isPositive: true, icon: Icons.event_available_rounded)),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: _MetricCard(label: 'Avg Rating', value: '4.8', trend: '+0.1', isPositive: true, icon: Icons.star_rounded)),
            const SizedBox(width: 12),
            Expanded(child: _MetricCard(label: 'Retention', value: '72%', trend: '+3%', isPositive: true, icon: Icons.loyalty_rounded)),
          ]),
        ]),
      ),
    );
  }
}

class _ServiceStat extends StatelessWidget {
  final String name; final int bookings; final int revenue; final double pct;
  const _ServiceStat({required this.name, required this.bookings, required this.revenue, required this.pct});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: AppColors.darkCard, borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.darkBorder, width: 0.5)),
      child: Column(children: [
        Row(children: [
          Expanded(child: Text(name, style: AppTypography.labelMedium.copyWith(color: AppColors.textPrimaryDark))),
          Text('₹$revenue', style: AppTypography.labelMedium.copyWith(color: AppColors.primary)),
        ]),
        const SizedBox(height: 8),
        ClipRRect(borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(value: pct, minHeight: 4, backgroundColor: AppColors.darkElevated, color: AppColors.primary)),
        const SizedBox(height: 4),
        Row(children: [
          Text('$bookings bookings', style: AppTypography.caption.copyWith(color: AppColors.textTertiaryDark)),
          const Spacer(),
          Text('${(pct * 100).toInt()}%', style: AppTypography.caption.copyWith(color: AppColors.textTertiaryDark)),
        ]),
      ]),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String label; final String value; final String trend; final bool isPositive; final IconData icon;
  const _MetricCard({required this.label, required this.value, required this.trend, required this.isPositive, required this.icon});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppColors.darkCard, borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.darkBorder, width: 0.5)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, size: 18, color: AppColors.textTertiaryDark),
        const SizedBox(height: 10),
        Text(value, style: AppTypography.headlineMedium.copyWith(color: AppColors.textPrimaryDark)),
        const SizedBox(height: 2),
        Text(label, style: AppTypography.labelSmall.copyWith(color: AppColors.textTertiaryDark)),
        const SizedBox(height: 6),
        Row(children: [
          Icon(isPositive ? Icons.trending_up_rounded : Icons.trending_down_rounded, size: 12, color: isPositive ? AppColors.success : AppColors.error),
          const SizedBox(width: 3),
          Text(trend, style: AppTypography.labelSmall.copyWith(color: isPositive ? AppColors.success : AppColors.error)),
        ]),
      ]),
    );
  }
}
