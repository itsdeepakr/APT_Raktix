import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/router/app_router.dart';

class ProviderDashboardScreen extends StatelessWidget {
  const ProviderDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Dashboard', style: AppTypography.headlineLarge.copyWith(color: AppColors.textPrimaryDark)),
                  Text('Dr. Priya Sharma\'s Clinic', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondaryDark)),
                ])),
                GestureDetector(
                  onTap: () => context.push(Routes.analytics),
                  child: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: AppColors.darkCard, borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.darkBorder, width: 0.5)),
                    child: const Icon(Icons.analytics_rounded, color: AppColors.primary, size: 22)),
                ),
              ]).animate().fadeIn(duration: 400.ms),

              const SizedBox(height: 20),

              // Revenue card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 8))]),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Today\'s Revenue', style: AppTypography.labelMedium.copyWith(color: Colors.white70)),
                  const SizedBox(height: 6),
                  Text('₹12,450', style: AppTypography.displayMedium.copyWith(color: Colors.white, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  Row(children: [
                    Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(6)),
                      child: Row(children: [
                        const Icon(Icons.trending_up_rounded, color: Colors.white, size: 14),
                        const SizedBox(width: 4),
                        Text('+18% vs yesterday', style: AppTypography.labelSmall.copyWith(color: Colors.white)),
                      ])),
                  ]),
                ]),
              ).animate().fadeIn(duration: 500.ms, delay: 100.ms).slideY(begin: 0.05, end: 0),

              const SizedBox(height: 16),

              // Stats grid
              Row(children: [
                Expanded(child: _StatCard(icon: Icons.event_available_rounded, label: 'Bookings', value: '8', subtext: 'Today', color: AppColors.info)),
                const SizedBox(width: 12),
                Expanded(child: _StatCard(icon: Icons.people_rounded, label: 'Patients', value: '156', subtext: 'This month', color: AppColors.success)),
                const SizedBox(width: 12),
                Expanded(child: _StatCard(icon: Icons.cancel_rounded, label: 'No-Shows', value: '2', subtext: 'This week', color: AppColors.warning)),
              ]).animate().fadeIn(duration: 500.ms, delay: 200.ms),

              const SizedBox(height: 24),

              // Weekly chart
              Text('Weekly Overview', style: AppTypography.headlineSmall.copyWith(color: AppColors.textPrimaryDark)),
              const SizedBox(height: 14),
              Container(
                height: 180, padding: const EdgeInsets.fromLTRB(8, 16, 16, 8),
                decoration: BoxDecoration(color: AppColors.darkCard, borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.darkBorder, width: 0.5)),
                child: BarChart(BarChartData(
                  barGroups: [
                    _bar(0, 7), _bar(1, 12), _bar(2, 9), _bar(3, 15), _bar(4, 8), _bar(5, 14), _bar(6, 6),
                  ],
                  borderData: FlBorderData(show: false),
                  gridData: const FlGridData(show: false),
                  titlesData: FlTitlesData(
                    leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 28,
                      getTitlesWidget: (v, _) {
                        const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                        return Padding(padding: const EdgeInsets.only(top: 8),
                          child: Text(days[v.toInt()], style: AppTypography.labelSmall.copyWith(color: AppColors.textTertiaryDark, fontSize: 9)));
                      })),
                  ),
                )),
              ).animate().fadeIn(duration: 500.ms, delay: 300.ms),

              const SizedBox(height: 24),

              // Today's appointments
              Text('Today\'s Schedule', style: AppTypography.headlineSmall.copyWith(color: AppColors.textPrimaryDark)),
              const SizedBox(height: 12),
              ...[
                _ScheduleItem(time: '09:00', name: 'Ravi Kumar', service: 'Consultation', status: 'Completed'),
                _ScheduleItem(time: '09:30', name: 'Anjali Patel', service: 'Skin Treatment', status: 'Completed'),
                _ScheduleItem(time: '10:00', name: 'Vikram Singh', service: 'Follow-up', status: 'In Progress'),
                _ScheduleItem(time: '10:30', name: 'Meera Joshi', service: 'Consultation', status: 'Upcoming'),
                _ScheduleItem(time: '11:00', name: 'Arjun Reddy', service: 'Lab Tests', status: 'Upcoming'),
              ].animate(interval: 80.ms).fadeIn(duration: 300.ms).slideX(begin: 0.03, end: 0),
            ],
          ),
        ),
      ),
    );
  }

  BarChartGroupData _bar(int x, double y) {
    return BarChartGroupData(x: x, barRods: [
      BarChartRodData(toY: y, width: 22, borderRadius: BorderRadius.circular(6),
        gradient: LinearGradient(colors: [AppColors.primary, AppColors.primaryLight], begin: Alignment.bottomCenter, end: Alignment.topCenter)),
    ]);
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon; final String label; final String value; final String subtext; final Color color;
  const _StatCard({required this.icon, required this.label, required this.value, required this.subtext, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppColors.darkCard, borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.darkBorder, width: 0.5)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(height: 10),
        Text(value, style: AppTypography.headlineLarge.copyWith(color: AppColors.textPrimaryDark)),
        Text(label, style: AppTypography.labelSmall.copyWith(color: AppColors.textSecondaryDark)),
        Text(subtext, style: TextStyle(fontSize: 9, color: AppColors.textTertiaryDark)),
      ]),
    );
  }
}

class _ScheduleItem extends StatelessWidget {
  final String time; final String name; final String service; final String status;
  const _ScheduleItem({required this.time, required this.name, required this.service, required this.status});

  @override
  Widget build(BuildContext context) {
    final statusColor = status == 'Completed' ? AppColors.success : status == 'In Progress' ? AppColors.info : AppColors.textTertiaryDark;
    return Container(
      margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: AppColors.darkCard, borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.darkBorder, width: 0.5)),
      child: Row(children: [
        Container(width: 44, padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(color: AppColors.darkElevated, borderRadius: BorderRadius.circular(8)),
          child: Center(child: Text(time, style: AppTypography.labelSmall.copyWith(color: AppColors.textSecondaryDark)))),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(name, style: AppTypography.labelMedium.copyWith(color: AppColors.textPrimaryDark)),
          Text(service, style: AppTypography.caption.copyWith(color: AppColors.textTertiaryDark)),
        ])),
        Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(color: statusColor.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
          child: Text(status, style: AppTypography.labelSmall.copyWith(color: statusColor, fontSize: 9))),
      ]),
    );
  }
}
