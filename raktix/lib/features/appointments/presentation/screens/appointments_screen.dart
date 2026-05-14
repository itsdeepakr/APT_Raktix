import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({super.key});
  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<AppointmentsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final _upcoming = [
    {'provider': 'Dr. Priya Sharma', 'service': 'Consultation', 'date': 'Today, 10:00 AM', 'status': 'Confirmed', 'icon': '🩺', 'color': 0xFF3B82F6, 'price': 500},
    {'provider': 'Luxe Salon', 'service': 'Haircut + Styling', 'date': 'Tomorrow, 3:00 PM', 'status': 'Pending', 'icon': '💇', 'color': 0xFFEC4899, 'price': 699},
  ];
  final _past = [
    {'provider': 'HealthFirst Labs', 'service': 'Blood Test', 'date': '10 May, 9:30 AM', 'status': 'Completed', 'icon': '🔬', 'color': 0xFF06B6D4, 'price': 299},
    {'provider': 'CleanPro', 'service': 'Deep Cleaning', 'date': '8 May, 11:00 AM', 'status': 'Completed', 'icon': '🏠', 'color': 0xFF10B981, 'price': 1499},
  ];

  @override
  void initState() { super.initState(); _tabController = TabController(length: 3, vsync: this); }
  @override
  void dispose() { _tabController.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Text('My Bookings', style: AppTypography.headlineLarge.copyWith(color: AppColors.textPrimaryDark)),
            ).animate().fadeIn(duration: 400.ms),
            const SizedBox(height: 16),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(color: AppColors.darkCard, borderRadius: BorderRadius.circular(12)),
              child: TabBar(
                controller: _tabController,
                labelColor: AppColors.primary, unselectedLabelColor: AppColors.textTertiaryDark,
                indicatorSize: TabBarIndicatorSize.tab, dividerHeight: 0,
                indicator: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(12)),
                labelStyle: AppTypography.labelMedium, unselectedLabelStyle: AppTypography.labelMedium,
                tabs: const [Tab(text: 'Upcoming'), Tab(text: 'Past'), Tab(text: 'Cancelled')],
              ),
            ).animate().fadeIn(duration: 400.ms, delay: 100.ms),

            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildList(_upcoming),
                  _buildList(_past),
                  Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.event_busy_rounded, size: 56, color: AppColors.darkBorder),
                    const SizedBox(height: 12),
                    Text('No cancelled bookings', style: AppTypography.bodyMedium.copyWith(color: AppColors.textTertiaryDark)),
                  ])),
                ],
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildList(List<Map<String, dynamic>> items) {
    if (items.isEmpty) return Center(child: Text('No bookings yet', style: AppTypography.bodyMedium.copyWith(color: AppColors.textTertiaryDark)));
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final a = items[index];
        final color = Color(a['color'] as int);
        final status = a['status'] as String;
        final statusColor = status == 'Confirmed' ? AppColors.success : status == 'Pending' ? AppColors.warning : AppColors.textTertiaryDark;
        return GestureDetector(
          onTap: () => context.push('/appointments/mock_$index'),
          child: Container(
            margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppColors.darkCard, borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.darkBorder, width: 0.5)),
            child: Row(children: [
              Container(width: 48, height: 48, decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(14)),
                child: Center(child: Text(a['icon'] as String, style: const TextStyle(fontSize: 24)))),
              const SizedBox(width: 14),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(a['provider'] as String, style: AppTypography.labelLarge.copyWith(color: AppColors.textPrimaryDark)),
                Text(a['service'] as String, style: AppTypography.caption.copyWith(color: AppColors.textTertiaryDark)),
                const SizedBox(height: 4),
                Row(children: [
                  Icon(Icons.schedule_rounded, size: 12, color: AppColors.textTertiaryDark),
                  const SizedBox(width: 4),
                  Text(a['date'] as String, style: AppTypography.labelSmall.copyWith(color: AppColors.textSecondaryDark)),
                ]),
              ])),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: statusColor.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
                  child: Text(status, style: AppTypography.labelSmall.copyWith(color: statusColor, fontSize: 9))),
                const SizedBox(height: 6),
                Text('₹${a['price']}', style: AppTypography.labelLarge.copyWith(color: AppColors.primary)),
              ]),
            ]),
          ),
        ).animate().fadeIn(duration: 300.ms, delay: Duration(milliseconds: 100 * index));
      },
    );
  }
}
