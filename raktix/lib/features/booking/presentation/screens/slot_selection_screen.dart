import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../../core/router/app_router.dart';

class SlotSelectionScreen extends StatefulWidget {
  final Map<String, dynamic> bookingData;
  const SlotSelectionScreen({super.key, required this.bookingData});
  @override
  State<SlotSelectionScreen> createState() => _SlotSelectionScreenState();
}

class _SlotSelectionScreenState extends State<SlotSelectionScreen> {
  DateTime _selectedDay = DateTime.now();
  DateTime _focusedDay = DateTime.now();
  String? _selectedSlot;

  final _slots = ['09:00 AM', '09:30 AM', '10:00 AM', '10:30 AM', '11:00 AM', '11:30 AM',
    '02:00 PM', '02:30 PM', '03:00 PM', '03:30 PM', '04:00 PM', '04:30 PM', '05:00 PM', '05:30 PM'];
  final _bookedSlots = {'10:00 AM', '02:30 PM', '05:00 PM'};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(backgroundColor: Colors.transparent, title: Text('Select Slot', style: AppTypography.headlineMedium.copyWith(color: AppColors.textPrimaryDark)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => context.pop())),
      body: Column(
        children: [
          // Calendar
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(color: AppColors.darkCard, borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.darkBorder, width: 0.5)),
            child: TableCalendar(
              firstDay: DateTime.now(), lastDay: DateTime.now().add(const Duration(days: 30)),
              focusedDay: _focusedDay, selectedDayPredicate: (d) => isSameDay(_selectedDay, d),
              onDaySelected: (sel, foc) => setState(() { _selectedDay = sel; _focusedDay = foc; _selectedSlot = null; }),
              calendarFormat: CalendarFormat.twoWeeks, headerStyle: HeaderStyle(
                formatButtonVisible: false, titleCentered: true,
                titleTextStyle: AppTypography.labelLarge.copyWith(color: AppColors.textPrimaryDark),
                leftChevronIcon: const Icon(Icons.chevron_left_rounded, color: AppColors.textSecondaryDark),
                rightChevronIcon: const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondaryDark),
              ),
              calendarStyle: CalendarStyle(
                todayDecoration: BoxDecoration(color: AppColors.primary.withOpacity(0.2), shape: BoxShape.circle),
                selectedDecoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                defaultTextStyle: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimaryDark),
                weekendTextStyle: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondaryDark),
                outsideDaysVisible: false,
              ),
              daysOfWeekStyle: DaysOfWeekStyle(
                weekdayStyle: AppTypography.labelSmall.copyWith(color: AppColors.textTertiaryDark),
                weekendStyle: AppTypography.labelSmall.copyWith(color: AppColors.textTertiaryDark),
              ),
            ),
          ).animate().fadeIn(duration: 400.ms),

          const SizedBox(height: 20),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(children: [
              Text('Available Slots', style: AppTypography.headlineSmall.copyWith(color: AppColors.textPrimaryDark)),
              const Spacer(),
              Row(children: [
                Container(width: 10, height: 10, decoration: BoxDecoration(color: AppColors.success, borderRadius: BorderRadius.circular(3))),
                const SizedBox(width: 4), Text('Available', style: AppTypography.caption.copyWith(color: AppColors.textTertiaryDark)),
                const SizedBox(width: 12),
                Container(width: 10, height: 10, decoration: BoxDecoration(color: AppColors.darkBorder, borderRadius: BorderRadius.circular(3))),
                const SizedBox(width: 4), Text('Booked', style: AppTypography.caption.copyWith(color: AppColors.textTertiaryDark)),
              ]),
            ])).animate().fadeIn(duration: 400.ms, delay: 200.ms),

          const SizedBox(height: 12),

          // Time slots grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 2.5),
              itemCount: _slots.length,
              itemBuilder: (context, index) {
                final slot = _slots[index]; final isBooked = _bookedSlots.contains(slot);
                final isSelected = _selectedSlot == slot;
                return GestureDetector(
                  onTap: isBooked ? null : () => setState(() => _selectedSlot = slot),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : isBooked ? AppColors.darkElevated : AppColors.darkCard,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: isSelected ? AppColors.primary : isBooked ? Colors.transparent : AppColors.darkBorder, width: 0.5),
                    ),
                    child: Center(child: Text(slot,
                      style: AppTypography.labelMedium.copyWith(
                        color: isSelected ? Colors.white : isBooked ? AppColors.textTertiaryDark.withOpacity(0.4) : AppColors.textSecondaryDark,
                        decoration: isBooked ? TextDecoration.lineThrough : null))),
                  ),
                );
              },
            ),
          ),

          // Confirm button
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            child: GradientButton(
              text: _selectedSlot != null ? 'Continue  •  $_selectedSlot' : 'Select a time slot',
              onPressed: _selectedSlot != null ? () {
                final data = {...widget.bookingData, 'date': _selectedDay.toIso8601String(), 'slot': _selectedSlot};
                context.push(Routes.bookingConfirm, extra: data);
              } : null,
            ),
          ),
        ],
      ),
    );
  }
}
